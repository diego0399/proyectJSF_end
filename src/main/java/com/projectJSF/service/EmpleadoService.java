package com.projectJSF.service;

import java.util.List;

import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;

import com.projectJSF.dto.ResultadoEmpleadoDTO;
import com.projectJSF.entity.Empleado;
import com.projectJSF.entity.TipoEmpleado;
@Stateless
public class EmpleadoService {
	@PersistenceContext(unitName = "CRUD_APP")
	private EntityManager em;
	
	
	public List<Empleado> empleados() {
		// Usa JOIN FETCH para cargar usuario junto a empleado y evitar lazy loading en la vista
        return em.createQuery(
            "SELECT e FROM Empleado e JOIN FETCH e.usuario u ORDER BY e.idEmpleado", Empleado.class)
            .getResultList();
	}
	public ResultadoEmpleadoDTO insertar(Empleado e) {

	    try {
	        // Validar nulos y campos obligatorios
	        if (e == null
	                || vacio(e.getNombre())
	                || vacio(e.getApellido())
	                || vacio(e.getCorreo())
	                || vacio(e.getCarnet())
	                || e.getFechaNacimiento() == null
	                || e.getTipoEmpleado() == null
	                || e.getTipoEmpleado().getIdTipoEmpleado() == null) {

	            return new ResultadoEmpleadoDTO(0, "Datos incompletos");
	        }

	        // Obtener y asignar TipoEmpleado gestionado
	        TipoEmpleado tipo = em.find(
	                TipoEmpleado.class,
	                e.getTipoEmpleado().getIdTipoEmpleado()
	        );

	        if (tipo == null) {
	            return new ResultadoEmpleadoDTO(0, "Tipo de empleado no existe");
	        }

	        e.setTipoEmpleado(tipo);

	        // Insertar empleado
	        em.persist(e);
	        em.flush(); // fuerza el INSERT para detectar duplicados

	        return new ResultadoEmpleadoDTO(1, "Empleado insertado correctamente");

	    } catch (Exception ex) {

	    	Throwable t = ex;
	        while (t != null) {
	            String msg = t.getMessage() == null ? "" : t.getMessage().toUpperCase();
	            if (msg.contains("SYS_C008241")) {
	                return new ResultadoEmpleadoDTO(-2, "Correo duplicado");
	            }
	            if (msg.contains("SYS_C008242")) {
	                return new ResultadoEmpleadoDTO(-1, "Carnet duplicado");
	            }
	            t = t.getCause();
	        }
	        return new ResultadoEmpleadoDTO(0, "Error al insertar empleado");
	    }
	}
	
	public ResultadoEmpleadoDTO actualizar(Empleado e) {

	    // Validaciones básicas
	    if (e == null
	            || e.getIdEmpleado() == null
	            || vacio(e.getNombre())
	            || vacio(e.getApellido())
	            || vacio(e.getCorreo())
	            || vacio(e.getCarnet())
	            || e.getFechaNacimiento() == null
	            || e.getTipoEmpleado() == null
	            || e.getTipoEmpleado().getIdTipoEmpleado() == null) {

	        return new ResultadoEmpleadoDTO(0, "Datos incompletos");
	    }

	    // Validar duplicados (excepto el mismo empleado)
	    if (correoDuplicado(e.getCorreo(), e.getIdEmpleado())) {
	        return new ResultadoEmpleadoDTO(-2, "Ese correo ya existe");
	    }

	    if (carnetDuplicado(e.getCarnet(), e.getIdEmpleado())) {
	        return new ResultadoEmpleadoDTO(-1, "Ese carnet ya existe");
	    }

	    try {
	        // Asegurar entidad gestionada
	        TipoEmpleado tipo = em.find(
	                TipoEmpleado.class,
	                e.getTipoEmpleado().getIdTipoEmpleado()
	        );

	        if (tipo == null) {
	            return new ResultadoEmpleadoDTO(0, "Tipo de empleado no existe");
	        }

	        e.setTipoEmpleado(tipo);

	        // UPDATE real
	        em.merge(e);
	        em.flush();

	        return new ResultadoEmpleadoDTO(1, "Empleado actualizado correctamente");

	    } catch (Exception ex) {
	        return new ResultadoEmpleadoDTO(0, "Error al actualizar empleado");
	    }
	}
	
	
	public ResultadoEmpleadoDTO eliminar(Long idEmpleado) {
	    try {
	        if (idEmpleado == null) {
	            return new ResultadoEmpleadoDTO(0, "ID inválido");
	        }

	        // Traer empleado (y su usuario si existe)
	        Empleado e = em.createQuery(
	                "SELECT e FROM Empleado e LEFT JOIN FETCH e.usuario WHERE e.idEmpleado = :id",
	                Empleado.class)
	            .setParameter("id", idEmpleado)
	            .getResultStream()
	            .findFirst()
	            .orElse(null);

	        if (e == null) {
	            return new ResultadoEmpleadoDTO(0, "Empleado no existe");
	        }

	        // Romper relación bidireccional para evitar problemas de FK / estado
	        if (e.getUsuario() != null) {
	            e.getUsuario().setEmpleado(null);
	            e.setUsuario(null);
	        }

	        em.remove(e);
	        em.flush();

	        return new ResultadoEmpleadoDTO(1, "Empleado eliminado correctamente");

	    } catch (Exception ex) {
	        return new ResultadoEmpleadoDTO(-1, "Error al eliminar empleado");
	    }
	}

	
	
	private boolean correoDuplicado(String correo, Long idEmpleado) {
	    Long c = em.createQuery(
	            "SELECT COUNT(e) FROM Empleado e " +
	            "WHERE UPPER(e.correo) = UPPER(:correo) " +
	            "AND e.idEmpleado <> :id",
	            Long.class)
	        .setParameter("correo", correo)
	        .setParameter("id", idEmpleado)
	        .getSingleResult();

	    return c > 0;
	}

	private boolean carnetDuplicado(String carnet, Long idEmpleado) {
	    Long c = em.createQuery(
	            "SELECT COUNT(e) FROM Empleado e " +
	            "WHERE e.carnet = :carnet " +
	            "AND e.idEmpleado <> :id",
	            Long.class)
	        .setParameter("carnet", carnet)
	        .setParameter("id", idEmpleado)
	        .getSingleResult();

	    return c > 0;
	}
	
	private boolean vacio(String s) {
        return s == null || s.trim().isEmpty();
    }
}
