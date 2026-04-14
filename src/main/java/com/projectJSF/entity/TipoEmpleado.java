package com.projectJSF.entity;
import javax.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "TIPOEMPLEADO")
public class TipoEmpleado implements Serializable{

	@Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "TIPOEMP_SEQ")
    @SequenceGenerator(name="TIPOEMP_SEQ", sequenceName="ISEQ$$_77205", allocationSize=1)
    @Column(name="ID_TIPOEMPLEADO")
	
    private Long idTipoEmpleado;

    @Column(name="NOMBRE", length=100)
    private String nombre;
    private static final long serialVersionUID = 1L;

	public Long getIdTipoEmpleado() {
		return idTipoEmpleado;
	}

	public void setIdTipoEmpleado(Long idTipoEmpleado) {
		this.idTipoEmpleado = idTipoEmpleado;
	}

	public String getNombre() {
		return nombre;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	} 
}