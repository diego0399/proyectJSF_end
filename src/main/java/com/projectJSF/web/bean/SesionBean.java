package com.projectJSF.web.bean;

import java.io.IOException;

import javax.faces.context.FacesContext;
import javax.faces.view.ViewScoped;
import javax.inject.Named;
import javax.servlet.http.HttpSession;

import java.io.Serializable;

@Named("sesionBean")
@ViewScoped
public class SesionBean implements Serializable {
	
	private static final long serialVersionUID = 1L;

	public void checkLogin() {
	    FacesContext fc = FacesContext.getCurrentInstance();

	    Object usuarioSesion =
	        fc.getExternalContext().getSessionMap().get("usuario");

	    if (usuarioSesion == null) {
	        try {
	            fc.getExternalContext()
	              .redirect(fc.getExternalContext()
	              .getRequestContextPath() + "/views/login/login.xhtml?faces-redirect=true");
	        } catch (IOException e) {
	            e.printStackTrace();
	        }
	    }
	}
	public String cerrarSesion() {
        FacesContext facesContext = FacesContext.getCurrentInstance();
        HttpSession session = (HttpSession) facesContext.getExternalContext().getSession(false);
        if (session != null) {
            session.invalidate();  // Invalida la sesión actual
        }
        return "/views/login/login.xhtml?faces-redirect=true"; // Redirige a la página de login
    }
	
	public void limpiarMensajes() {
	    FacesContext.getCurrentInstance().getMessageList().clear();
	}

}
