package modelo;
public class Usuario {
    private int id; private String nombre,correo,clave,perfil,estado,fechaRegistro;
    public Usuario(){}
    public int    getId()              {return id;}       public void setId(int v)       {id=v;}
    public String getNombre()          {return nombre;}   public void setNombre(String v) {nombre=v;}
    public String getCorreo()          {return correo;}   public void setCorreo(String v) {correo=v;}
    public String getClave()           {return clave;}    public void setClave(String v)  {clave=v;}
    public String getPerfil()          {return perfil;}   public void setPerfil(String v) {perfil=v;}
    public String getEstado()          {return estado;}   public void setEstado(String v) {estado=v;}
    public String getFechaRegistro()   {return fechaRegistro;} public void setFechaRegistro(String v){fechaRegistro=v;}
    public boolean esAdmin()      {return "admin".equals(perfil);}
    public boolean esEstudiante() {return "estudiante".equals(perfil);}
    public boolean estaActivo()   {return "activo".equals(estado);}
}
