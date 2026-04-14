package com.projectJSF.dto;

import java.util.*;

public class ResultadoLoginDTO {
	 private Integer resultado;
	 private Long idUsuario;
	 private String login;
	 private String nombre;
	 private String apellido;
	 private String correo;
	 private Integer idTipoEmpleado;
	 private Date fechaNacimiento;
	 private String carnet;
	 private String mensaje;
	 
	 public ResultadoLoginDTO(
		        Integer resultado,
		        Long idUsuario,
		        String login,
		        String nombre,
		        String apellido,
		        String correo,
		        Date fechaNacimiento,
		        String carnet,
		        Integer idTipoEmpleado,
		        String mensaje
		    ) {
		        this.resultado = resultado;
		        this.idUsuario = idUsuario;
		        this.login = login;
		        this.nombre = nombre;
		        this.apellido = apellido;
		        this.correo = correo;
		        this.fechaNacimiento = fechaNacimiento;
		        this.carnet = carnet;
		        this.idTipoEmpleado = idTipoEmpleado;
		        this.mensaje = mensaje;
		    }
	 
    public ResultadoLoginDTO(Integer resultado, String mensaje) {
	    this.resultado = resultado;
	    this.mensaje = mensaje;
	}
	public Integer getResultado() {
		return resultado;
	}
	public void setResultado(Integer resultado) {
		this.resultado = resultado;
	}
	public Date getFechaNacimiento() {
		return fechaNacimiento;
	}

	public void setFechaNacimiento(Date fechaNacimiento) {
		this.fechaNacimiento = fechaNacimiento;
	}

	public String getCarnet() {
		return carnet;
	}

	public void setCarnet(String carnet) {
		this.carnet = carnet;
	}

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
	public String getNombre() {
		return nombre;
	}
	public void setNombre(String nombre) {
		this.nombre = nombre;
	}
	public String getApellido() {
		return apellido;
	}
	public void setApellido(String apellido) {
		this.apellido = apellido;
	}
	public String getCorreo() {
		return correo;
	}
	public void setCorreo(String correo) {
		this.correo = correo;
	}
	public Integer getIdTipoEmpleado() {
		return idTipoEmpleado;
	}
	public void setIdTipoEmpleado(Integer idTipoEmpleado) {
		this.idTipoEmpleado = idTipoEmpleado;
	}

	public String getMensaje() {
		return mensaje;
	}

	public void setMensaje(String mensaje) {
		this.mensaje = mensaje;
	}
	 
	 
}
