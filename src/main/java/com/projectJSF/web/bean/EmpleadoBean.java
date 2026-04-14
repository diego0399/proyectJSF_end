package com.projectJSF.web.bean;

import com.projectJSF.dto.ResultadoEmpleadoDTO;
import com.projectJSF.entity.Empleado;
import com.projectJSF.entity.TipoEmpleado;
import com.projectJSF.service.EmpleadoService;

import javax.annotation.PostConstruct;
import javax.faces.application.FacesMessage;
import javax.faces.context.FacesContext;
import javax.faces.view.ViewScoped;
import javax.inject.Inject;
import javax.inject.Named;
import java.io.Serializable;
import java.util.List;

@Named("empleadoBean")
@ViewScoped
public class EmpleadoBean implements Serializable {

    private static final long serialVersionUID = 1L;

    private Empleado empleado;
    private boolean modoEdicion; 
    private List<Empleado> listaEmpleados;
    private List<TipoEmpleado> listaTipos;

    @Inject
    private EmpleadoService service;

    @PostConstruct
    public void init() {
        empleado = new Empleado();
        empleado.setTipoEmpleado(new TipoEmpleado());

        listaEmpleados = service.empleados();
    }

	public void insertar() {
        try {
            ResultadoEmpleadoDTO r = service.insertar(empleado);

            switch (r.getResultado()) {
                case 1:
                    msgInfo(r.getMensaje());
                    listaEmpleados = service.empleados();
                    break;

                case -2:
                    msgWarn(r.getMensaje());
                    break;

                case -1:
                	msgWarn(r.getMensaje());
                    break;

                default:
                    msgError(r.getMensaje());
            }

        } catch (Exception e) {
            msgError("Ocurrió un error inesperado");
            // log.error("Error insertando empleado", e);
        }
    }
	
	public void actualizar() {
		try {
            ResultadoEmpleadoDTO r = service.actualizar(empleado);

            switch (r.getResultado()) {
                case 1:
                    msgInfo(r.getMensaje());
                    listaEmpleados = service.empleados();
                    break;

                case -2:
                    msgWarn(r.getMensaje());
                    break;

                case -1:
                	msgWarn(r.getMensaje());
                    break;

                default:
                    msgError(r.getMensaje());
            }

        } catch (Exception e) {
            msgError("Ocurrió un error inesperado");
        }
	}
	public void eliminar(Empleado e){
		try {
            ResultadoEmpleadoDTO r = service.eliminar(e.getIdEmpleado());

            switch (r.getResultado()) {
                case 1:
                    msgInfo(r.getMensaje());
                    listaEmpleados = service.empleados();
                    break;

                case -2:
                    msgWarn(r.getMensaje());
                    break;

                case -1:
                	msgWarn(r.getMensaje());
                    break;

                default:
                    msgError(r.getMensaje());
            }

        } catch (Exception ex) {
            msgError("Ocurrió un error inesperado");
        }
	}
	
	public void seleccionarUsuario(Empleado e) {
	    modoEdicion = true;
	    this.empleado = e;
	}
	public void nuevoUsuario() {
	    modoEdicion = false;
	    empleado = new Empleado();
	    empleado.setTipoEmpleado(new TipoEmpleado());
	}

    private void msgInfo(String t) {
        FacesContext.getCurrentInstance().addMessage(
                null,
                new FacesMessage(FacesMessage.SEVERITY_INFO, "Info", t)
        );
    }

    private void msgWarn(String t) {
        FacesContext.getCurrentInstance().addMessage(
                null,
                new FacesMessage(FacesMessage.SEVERITY_WARN, "Aviso", t)
        );
    }

    private void msgError(String t) {
        FacesContext.getCurrentInstance().addMessage(
                null,
                new FacesMessage(FacesMessage.SEVERITY_ERROR, "Error", t)
        );
    }

    // Getters y Setters
    public Empleado getEmpleado() {
        return empleado;
    }

    public void setEmpleado(Empleado empleado) {
        this.empleado = empleado;
    }

    public List<Empleado> getListaEmpleados() {
        return listaEmpleados;
    }

    public List<TipoEmpleado> getListaTipos() {
        return listaTipos;
    }
    public boolean isModoEdicion() {
		return modoEdicion;
	}

	public void setModoEdicion(boolean modoEdicion) {
		this.modoEdicion = modoEdicion;
	}
}
