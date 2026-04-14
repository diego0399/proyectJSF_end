package com.projectJSF.dto;

import java.io.Serializable;

public class ResultadoEmpleadoDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int resultado;
    private String mensaje;

    public ResultadoEmpleadoDTO(int resultado, String mensaje) {
        this.resultado = resultado;
        this.mensaje = mensaje;
    }

    public int getResultado() { return resultado; }
    public void setResultado(int resultado) { this.resultado = resultado; }

    public String getMensaje() { return mensaje; }
    public void setMensaje(String mensaje) { this.mensaje = mensaje; }
}
