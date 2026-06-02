package modelo;
public class Pregunta {
    private int id,categoriaId,correcta;
    private String pregunta,opcionA,opcionB,opcionC,opcionD,explicacion,imagenUrl;
    public Pregunta(){}
    public int    getId()              {return id;}          public void setId(int v)          {id=v;}
    public int    getCategoriaId()     {return categoriaId;} public void setCategoriaId(int v)  {categoriaId=v;}
    public int    getCorrecta()        {return correcta;}    public void setCorrecta(int v)     {correcta=v;}
    public String getPregunta()        {return pregunta;}    public void setPregunta(String v)  {pregunta=v;}
    public String getOpcionA()         {return opcionA;}     public void setOpcionA(String v)   {opcionA=v;}
    public String getOpcionB()         {return opcionB;}     public void setOpcionB(String v)   {opcionB=v;}
    public String getOpcionC()         {return opcionC;}     public void setOpcionC(String v)   {opcionC=v;}
    public String getOpcionD()         {return opcionD;}     public void setOpcionD(String v)   {opcionD=v;}
    public String getExplicacion()     {return explicacion;} public void setExplicacion(String v){explicacion=v;}
    public String getImagenUrl()       {return imagenUrl;}   public void setImagenUrl(String v) {imagenUrl=v;}
}
