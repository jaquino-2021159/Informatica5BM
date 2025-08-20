package controlador;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.Categorias;
import modelo.CategoriasDAO;
import modelo.Perifericos;
import modelo.PerifericosDAO;

@WebServlet(name = "Controlador", urlPatterns = {"/Controlador"})
@MultipartConfig
public class Controlador extends HttpServlet {

    Categorias categorias = new Categorias();
    CategoriasDAO categoriasDAO = new CategoriasDAO();
    int codCategoria;

    Perifericos perifericos = new Perifericos();
    PerifericosDAO perifericosDAO = new PerifericosDAO();
    int codPeriferico;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String menu = request.getParameter("menu");
        String accion = request.getParameter("accion");

        // Si el menú es "Salir", manejamos la lógica aquí para evitar conflictos
        if (menu != null && menu.equals("Salir")) {
            // Invalida la sesión actual para "cerrar la sesión"
            if (request.getSession(false) != null) {
                request.getSession(false).invalidate();
            }
            // Redirige a la página de inicio o login para romper el bucle
            response.sendRedirect("index.jsp");
            return;
        }

        if (menu.equals("Principal")) {
            request.getRequestDispatcher("index.jsp").forward(request, response);
        } else if (menu.equals("Categorias")) {
            switch (accion) {
                case "Listar":
                    List<Categorias> listaCategorias = categoriasDAO.listar();
                    request.setAttribute("categorias", listaCategorias);
                    request.getRequestDispatcher("categoria.jsp").forward(request, response);
                    break;
                    
                case "Agregar":
                    String nombreCategoria = request.getParameter("nombre-categoria");
                    String descripcionCategoria = request.getParameter("descripcion-categoria");
                    
                    categorias.setNombreCategoria(nombreCategoria);
                    categorias.setDescripcionCategoria(descripcionCategoria);
                    
                    categoriasDAO.agregar(categorias);
                    
                    response.sendRedirect("Controlador?menu=Categorias&accion=Listar");
                    break;
                    
                case "Eliminar":
                    codCategoria = Integer.parseInt(request.getParameter("id"));
                    categoriasDAO.eliminar(codCategoria);
                    response.sendRedirect("Controlador?menu=Categorias&accion=Listar");
                    break;
                    
                case "Cargar":
                    codCategoria = Integer.parseInt(request.getParameter("id"));
                    Categorias categoriaSeleccionada = categoriasDAO.listarId(codCategoria);
                    request.setAttribute("categoriaSeleccionada", categoriaSeleccionada);
                    request.getRequestDispatcher("Controlador?menu=Categorias&accion=Listar").forward(request, response);
                    break;
                    
                case "Actualizar":
                    codCategoria = Integer.parseInt(request.getParameter("codigo-categoria"));
                    String nombreActualizar = request.getParameter("nombre-categoria");
                    String descripcionActualizar = request.getParameter("descripcion-categoria");
                    
                    categorias.setCodigoCategoria(codCategoria);
                    categorias.setNombreCategoria(nombreActualizar);
                    categorias.setDescripcionCategoria(descripcionActualizar);
                    
                    categoriasDAO.actualizar(categorias);
                    
                    response.sendRedirect("Controlador?menu=Categorias&accion=Listar");
                    break;
                    
                case "Buscar":
                    String idParam = request.getParameter("id");
                    if (idParam != null && !idParam.isEmpty()) {
                        try {
                            int idBuscar = Integer.parseInt(idParam);
                            Categorias categoriaEncontrada = categoriasDAO.listarId(idBuscar);
                            List<Categorias> listaEncontrada = new ArrayList<>();
                            if (categoriaEncontrada != null && categoriaEncontrada.getNombreCategoria() != null) {
                                listaEncontrada.add(categoriaEncontrada);
                            }
                            request.setAttribute("categorias", listaEncontrada);
                        } catch (NumberFormatException e) {
                            request.setAttribute("categorias", categoriasDAO.listar());
                        }
                    } else {
                        request.setAttribute("categorias", categoriasDAO.listar());
                    }
                    request.getRequestDispatcher("categoria.jsp").forward(request, response);
                    break;
                    
                default:
                    List<Categorias> lista = categoriasDAO.listar();
                    request.setAttribute("categorias", lista);
                    request.getRequestDispatcher("categoria.jsp").forward(request, response);
                    break;
            }
        } else if (menu.equals("Perifericos")) {
            switch (accion) {
                case "Listar":
                    List<Perifericos> listaPerifericos = perifericosDAO.listar();
                    List<Categorias> listaCategorias = categoriasDAO.listar();
                    request.setAttribute("perifericos", listaPerifericos);
                    request.setAttribute("categorias", listaCategorias);
                    request.getRequestDispatcher("periferico.jsp").forward(request, response);
                    break;

                case "Agregar":
                    String nombrePeriferico = request.getParameter("nombre-periferico");
                    String marcaPeriferico = request.getParameter("marca-periferico");
                    String modeloPeriferico = request.getParameter("modelo-periferico");
                    BigDecimal precioPeriferico = new BigDecimal(request.getParameter("precio-periferico"));
                    int stockPeriferico = Integer.parseInt(request.getParameter("stock-periferico"));
                    int codigoCategoria = Integer.parseInt(request.getParameter("codigo-categoria"));

                    perifericos.setNombrePeriferico(nombrePeriferico);
                    perifericos.setMarcaPeriferico(marcaPeriferico);
                    perifericos.setModeloPeriferico(modeloPeriferico);
                    perifericos.setPrecioPeriferico(precioPeriferico);
                    perifericos.setStockPeriferico(stockPeriferico);
                    perifericos.setCodigoCategoria(codigoCategoria);

                    perifericosDAO.agregar(perifericos);
                    response.sendRedirect("Controlador?menu=Perifericos&accion=Listar");
                    break;

                case "Eliminar":
                    codPeriferico = Integer.parseInt(request.getParameter("id"));
                    perifericosDAO.eliminar(codPeriferico);
                    response.sendRedirect("Controlador?menu=Perifericos&accion=Listar");
                    break;

                case "Cargar":
                    codPeriferico = Integer.parseInt(request.getParameter("id"));
                    Perifericos perifericoSeleccionado = perifericosDAO.listarId(codPeriferico);
                    request.setAttribute("perifericoSeleccionado", perifericoSeleccionado);
                    request.getRequestDispatcher("Controlador?menu=Perifericos&accion=Listar").forward(request, response);
                    break;

                case "Actualizar":
                    codPeriferico = Integer.parseInt(request.getParameter("codigo-periferico"));
                    String nombreActualizar = request.getParameter("nombre-periferico");
                    String marcaActualizar = request.getParameter("marca-periferico");
                    String modeloActualizar = request.getParameter("modelo-periferico");
                    BigDecimal precioActualizar = new BigDecimal(request.getParameter("precio-periferico"));
                    int stockActualizar = Integer.parseInt(request.getParameter("stock-periferico"));
                    int codigoCategoriaActualizar = Integer.parseInt(request.getParameter("codigo-categoria"));

                    perifericos.setCodigoPeriferico(codPeriferico);
                    perifericos.setNombrePeriferico(nombreActualizar);
                    perifericos.setMarcaPeriferico(marcaActualizar);
                    perifericos.setModeloPeriferico(modeloActualizar);
                    perifericos.setPrecioPeriferico(precioActualizar);
                    perifericos.setStockPeriferico(stockActualizar);
                    perifericos.setCodigoCategoria(codigoCategoriaActualizar);

                    perifericosDAO.actualizar(perifericos);
                    response.sendRedirect("Controlador?menu=Perifericos&accion=Listar");
                    break;

                case "Buscar":
                    String idPeriferico = request.getParameter("id");
                    if (idPeriferico != null && !idPeriferico.isEmpty()) {
                        try {
                            int idBuscar = Integer.parseInt(idPeriferico);
                            Perifericos perifericoEncontrado = perifericosDAO.listarId(idBuscar);
                            List<Perifericos> listaEncontrada = new ArrayList<>();
                            if (perifericoEncontrado != null && perifericoEncontrado.getNombrePeriferico() != null) {
                                listaEncontrada.add(perifericoEncontrado);
                            }
                            request.setAttribute("perifericos", listaEncontrada);
                            request.setAttribute("categorias", categoriasDAO.listar());
                        } catch (NumberFormatException e) {
                            request.setAttribute("perifericos", perifericosDAO.listar());
                            request.setAttribute("categorias", categoriasDAO.listar());
                        }
                    } else {
                        request.setAttribute("perifericos", perifericosDAO.listar());
                        request.setAttribute("categorias", categoriasDAO.listar());
                    }
                    request.getRequestDispatcher("periferico.jsp").forward(request, response);
                    break;
                    
                default:
                    List<Perifericos> listaP = perifericosDAO.listar();
                    List<Categorias> listaC = categoriasDAO.listar();
                    request.setAttribute("perifericos", listaP);
                    request.setAttribute("categorias", listaC);
                    request.getRequestDispatcher("periferico.jsp").forward(request, response);
                    break;
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}