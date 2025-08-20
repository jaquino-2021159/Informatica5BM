package modelo;
import config.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CategoriasDAO {
    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;
    int resp;
    
    public List listar() {
        String sql = "call sp_ListarCategorias()";
        List<Categorias> listaCategorias = new ArrayList<>();
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Categorias cat = new Categorias();
                cat.setCodigoCategoria(rs.getInt(1));
                cat.setNombreCategoria(rs.getString(2));
                cat.setDescripcionCategoria(rs.getString(3));
                listaCategorias.add(cat);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return listaCategorias;
    }
    
    public Categorias listarPorId(int id) {
        String sql = "select * from Categorias where codigoCategoria = ?";
        Categorias categoria = new Categorias();
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                categoria.setCodigoCategoria(rs.getInt(1));
                categoria.setNombreCategoria(rs.getString(2));
                categoria.setDescripcionCategoria(rs.getString(3));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return categoria;
    }
    
    public int agregar(Categorias categoria) {
        String sql = "call sp_AgregarCategoria(?, ?)";
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setString(1, categoria.getNombreCategoria());
            ps.setString(2, categoria.getDescripcionCategoria());
            ps.executeUpdate();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return resp;
    }
    
    // Método para listar una categoría por su ID utilizando el procedimiento almacenado sp_BuscarCategoria
    public Categorias listarId(int id) {
        String sql = "call sp_BuscarCategoria(?)";
        Categorias categoria = new Categorias();
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                categoria.setCodigoCategoria(rs.getInt(1));
                categoria.setNombreCategoria(rs.getString(2));
                categoria.setDescripcionCategoria(rs.getString(3));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return categoria;
    }
    
    // Método para actualizar una categoría existente utilizando el procedimiento almacenado sp_EditarCategoria
    public int actualizar(Categorias cat) {
        String sql = "call sp_EditarCategoria(?, ?, ?)";
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, cat.getCodigoCategoria());
            ps.setString(2, cat.getNombreCategoria());
            ps.setString(3, cat.getDescripcionCategoria());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return resp;
    }

    // Método para eliminar una categoría por su ID utilizando el procedimiento almacenado sp_EliminarCategoria
    public void eliminar(int id) {
        String sql = "call sp_EliminarCategoria(?)";
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}