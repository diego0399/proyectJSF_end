package com.projectJSF.web.bean;

import java.io.Serializable;

import javax.annotation.PostConstruct;
import javax.faces.application.FacesMessage;
import javax.faces.context.FacesContext;
import javax.faces.view.ViewScoped;
import javax.inject.Inject;
import javax.inject.Named;
import javax.servlet.http.HttpSession;

import com.projectJSF.dto.ResultadoLoginDTO;
import com.projectJSF.entity.Usuario;
import com.projectJSF.service.UsuarioService;

@Named("usuarioBean")
@ViewScoped
public class UsuarioBean implements Serializable {
	private static final long serialVersionUID = 1L;
	private Usuario usuario;

	@Inject
	private UsuarioService service;

	@PostConstruct
	public void init() {
		usuario = new Usuario();
	}

	public String login() {

		try {
			if (usuario.getLogin() == null || usuario.getLogin().trim().isEmpty()) {
				msgError("Debe ingresar el usuario.");
				return null;
			}

			if (usuario.getPass() == null || usuario.getPass().trim().isEmpty()) {
				msgError("Debe ingresar la contraseña.");
				return null;
			}
			ResultadoLoginDTO r = service.validarUsuario(usuario.getLogin(), usuario.getPass());

			switch (r.getResultado()) {

			case 0:
				msgWarn("Usuario incorrecto");
				return null;

			case 1:
				msgWarn("Contraseña incorrecta");
				return null;
			case 2:
				msgInfo(r.getMensaje());
				HttpSession session = (HttpSession) FacesContext.getCurrentInstance().getExternalContext()
						.getSession(true);
				session.setAttribute("usuario", r);
				return "/views/principal.xhtml?faces-redirect=true";
			default:
				msgError("Resultado no reconocido");
				return null;
			}

		} catch (Exception e) {
			msgError("Ocurrió un error inesperado");
			return null;
		}
	}

	private void msgInfo(String t) {
		FacesContext.getCurrentInstance().addMessage(null, new FacesMessage(FacesMessage.SEVERITY_INFO, "Info", t));
	}

	private void msgWarn(String t) {
		FacesContext.getCurrentInstance().addMessage(null, new FacesMessage(FacesMessage.SEVERITY_WARN, "Aviso", t));
	}

	private void msgError(String t) {
		FacesContext.getCurrentInstance().addMessage(null, new FacesMessage(FacesMessage.SEVERITY_ERROR, "Error", t));
	}

	public Usuario getUsuario() {
		return usuario;
	}

	public void setUsuario(Usuario usuario) {
		this.usuario = usuario;
	}

}
