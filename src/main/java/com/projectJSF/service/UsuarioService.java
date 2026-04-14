package com.projectJSF.service;

import javax.ejb.Stateless;
import javax.persistence.*;

import com.projectJSF.dto.ResultadoLoginDTO;

@Stateless
public class UsuarioService {
	@PersistenceContext(unitName = "CRUD_APP")
	private EntityManager em;

	public ResultadoLoginDTO validarUsuario(String login, String password) {

		try {

			StoredProcedureQuery sp = em.createNamedStoredProcedureQuery("Usuario.validarUsuario");

			sp.setParameter("p_login", login);
			sp.setParameter("p_password", password);

			sp.execute();

			Integer resultado = (Integer) sp.getOutputParameterValue("p_resultado");

			if (resultado != null && resultado == 2) {

				// Conversión segura Oracle DATE → Java Date
				Object fechaObj = sp.getOutputParameterValue("p_fecha_nacimiento");

				java.util.Date fechaNacimiento = null;

				if (fechaObj instanceof java.sql.Timestamp) {
					fechaNacimiento = new java.util.Date(((java.sql.Timestamp) fechaObj).getTime());
				} else if (fechaObj instanceof java.sql.Date) {
					fechaNacimiento = new java.util.Date(((java.sql.Date) fechaObj).getTime());
				}

				return new ResultadoLoginDTO(
						resultado, 
						(Long) sp.getOutputParameterValue("p_id_usuario"),
						(String) sp.getOutputParameterValue("p_login_usuario"),
						(String) sp.getOutputParameterValue("p_nombre"),
						(String) sp.getOutputParameterValue("p_apellido"),
						(String) sp.getOutputParameterValue("p_correo"), fechaNacimiento,
						(String) sp.getOutputParameterValue("p_carnet"),
						(Integer) sp.getOutputParameterValue("p_id_tipoempleado"), "Inicio de sesión correcto");
			} else if (resultado == 1) {
				return new ResultadoLoginDTO(1, "Contraseña incorrecta");
			} else {
				// Login inválido
				return new ResultadoLoginDTO(0, "Login incorrecto");
			}
			// Login inválido

		} catch (Exception e) {

			// Log real (archivo / consola / sistema)
			e.printStackTrace();

			// Error técnico controlado
			return new ResultadoLoginDTO(-1, "Error interno al validar usuario");
		}
	}
}
