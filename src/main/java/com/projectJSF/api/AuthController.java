package com.projectJSF.api;

import java.util.HashMap;
import java.util.Map;

import javax.ejb.EJB;
import javax.ws.rs.*;
import javax.ws.rs.core.MediaType;
import javax.ws.rs.core.Response;

import com.projectJSF.dto.LoginRequestDTO;
import com.projectJSF.dto.ResultadoLoginDTO;
import com.projectJSF.service.UsuarioService;

@Path("/auth")
@Consumes(MediaType.APPLICATION_JSON)
@Produces(MediaType.APPLICATION_JSON)
public class AuthController {

    @EJB
    private UsuarioService usuarioService;

    // POST /api/auth/login
    @POST
    @Path("/login")
    public Response login(LoginRequestDTO req) {

        if (req == null || isBlank(req.login) || isBlank(req.password)) {
            return Response.status(400).entity(msg(0, "Login y password son requeridos")).build();
        }

        ResultadoLoginDTO r = usuarioService.validarUsuario(req.login, req.password);

        // 2 = ok, 0 = credenciales malas, -1 = error interno (según tu service)
        if (r.getResultado() == 2) {
            return Response.ok(r).build();
        }
        if (r.getResultado() == 0 || r.getResultado() == 1) {
            return Response.status(401).entity(r).build(); // Unauthorized	
        }
        return Response.status(500).entity(r).build();
    }

    private boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }

    private Map<String, Object> msg(int codigo, String mensaje) {
        Map<String, Object> m = new HashMap<>();
        m.put("codigo", codigo);
        m.put("mensaje", mensaje);
        return m;
    }
}
