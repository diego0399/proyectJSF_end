package com.projectJSF.entity;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.OneToOne;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;
import javax.persistence.NamedStoredProcedureQuery;
import javax.persistence.StoredProcedureParameter;
import javax.persistence.ParameterMode;


@Entity
@Table (name = "USUARIO")
@NamedStoredProcedureQuery(
	    name = "Usuario.validarUsuario",
	    procedureName = "SP_VALIDAR_USUARIO",
	    parameters = {
	        @StoredProcedureParameter(mode = ParameterMode.IN,  name = "p_login",  type = String.class),
	        @StoredProcedureParameter(mode = ParameterMode.IN,  name = "p_password", type = String.class),

	        @StoredProcedureParameter(mode = ParameterMode.OUT, name = "p_resultado", type = Integer.class),
	        @StoredProcedureParameter(mode = ParameterMode.OUT, name = "p_id_usuario", type = Long.class),
	        @StoredProcedureParameter(mode = ParameterMode.OUT, name = "p_login_usuario", type = String.class),
	        @StoredProcedureParameter(mode = ParameterMode.OUT, name = "p_nombre", type = String.class),
	        @StoredProcedureParameter(mode = ParameterMode.OUT, name = "p_apellido", type = String.class),
	        @StoredProcedureParameter(mode = ParameterMode.OUT, name = "p_correo", type = String.class),
	        @StoredProcedureParameter(mode = ParameterMode.OUT, name = "p_fecha_nacimiento", type = java.util.Date.class),
	        @StoredProcedureParameter(mode = ParameterMode.OUT, name = "p_carnet", type = String.class),
	        @StoredProcedureParameter(mode = ParameterMode.OUT, name = "p_id_tipoempleado", type = Integer.class)
	    }
	)
public class Usuario {
	@Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "USU_SEQ")
    @SequenceGenerator(name = "USU_SEQ", sequenceName = "ISEQ$$_77207", allocationSize = 1)
    @Column(name = "ID_USUARIO")
    private Long idUsuario;

    @Column(name = "LOGIN", nullable = false, length = 100)
    private String login;

    @Column(name = "PASS", nullable = false, length = 200)
    private String pass;

    @Column(name = "ESTADO", nullable = false)
    private Integer estado = 1;

    // Relación con Empleado
    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "ID_EMPLEADO")
    private Empleado empleado;
    
	public Long getIdUsuario() {
		return idUsuario;
	}

	public void setIdUsuario(Long idUsuario) {
		this.idUsuario = idUsuario;
	}

	public String getLogin() {
		return login;
	}

	public void setLogin(String login) {
		this.login = login;
	}

	public String getPass() {
		return pass;
	}

	public void setPass(String pass) {
		this.pass = pass;
	}

	public Integer getEstado() {
		return estado;
	}

	public void setEstado(Integer estado) {
		this.estado = estado;
	}

	public Empleado getEmpleado() {
		return empleado;
	}

	public void setEmpleado(Empleado empleado) {
		this.empleado = empleado;
	}
}
