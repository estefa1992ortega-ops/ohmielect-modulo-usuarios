package com.electricol.ohmielect.dao;

import com.electricol.ohmielect.model.Usuario;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

public class UsuarioDAO {

    private static final List<Usuario> USUARIOS = Collections.synchronizedList(new ArrayList<>());
    private static final AtomicInteger SECUENCIA = new AtomicInteger(1);

    static {
        USUARIOS.add(new Usuario(
            SECUENCIA.getAndIncrement(),
            "Administrador Electricol",
            "admin@electricol.com",
            "Administrador",
            true
        ));
    }

    public List<Usuario> listarTodos() {
        synchronized (USUARIOS) {
            return new ArrayList<>(USUARIOS);
        }
    }

    public boolean existeCorreo(String correo) {
        if (correo == null) return false;
        synchronized (USUARIOS) {
            for (Usuario u : USUARIOS) {
                if (u.getCorreoElectronico().equalsIgnoreCase(correo.trim())) {
                    return true;
                }
            }
        }
        return false;
    }

    public void guardar(Usuario usuario) {
        usuario.setId(SECUENCIA.getAndIncrement());
        USUARIOS.add(usuario);
    }

    public boolean eliminarPorId(int id) {
        synchronized (USUARIOS) {
            return USUARIOS.removeIf(u -> u.getId() == id);
        }
    }
}