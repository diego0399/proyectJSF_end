package com.projectJSF.entity;

import javax.persistence.Entity;
import javax.persistence.Table;
import javax.persistence.*;
import java.util.Date;

@Entity
@Table (name = "EMPLEADO")
public class Empleado {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name="ID_EMPLEADO")
	private Long idEmpleado;
	
	@Column(name="NOMBRE", nullable=false, length =100)
	private String nombre;
	
	@Column(name="APELLIDO", nullable=false, length =100)
	private String apellido;
	
	@Column(name="CORREO", length=100)
    private String correo;
	
	@Temporal(TemporalType.DATE)
    @Column(name="FECHA_NACIMIENTO")
    private Date fechaNacimiento;
	
	@Column(name="CARNET", length=50)
    private String carnet;
	
	@ManyToOne
    @JoinColumn(name="ID_TIPOEMPLEADO")
    private TipoEmpleado tipoEmpleado;
	
    @OneToOne(mappedBy = "empleado", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private Usuario usuario;

	public Usuario getUsuario() {
		return usuario;
	}

	public void setUsuario(Usuario usuario) {
		this.usuario = usuario;
	}

	public Long getIdEmpleado() {
		return idEmpleado;
	}

	public void setIdEmpleado(Long idEmpleado) {
		this.idEmpleado = idEmpleado;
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

	public TipoEmpleado getTipoEmpleado() {
		return tipoEmpleado;
	}

	public void setTipoEmpleado(TipoEmpleado tipoEmpleado) {
		this.tipoEmpleado = tipoEmpleado;
	}
}
