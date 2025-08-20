package modelo;

import config.Conexion;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class PerifericosDAO {
    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;
    int resp;

    public List listar() {
        String sql = "call sp_ListarPerifericos()";
        List<Perifericos> listaPerifericos = new ArrayList<>();
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Perifericos periferico = new Perifericos();
                periferico.setCodigoPeriferico(rs.getInt(1));
                periferico.setNombrePeriferico(rs.getString(2));
                periferico.setMarcaPeriferico(rs.getString(3));
                periferico.setModeloPeriferico(rs.getString(4));
                periferico.setPrecioPeriferico(rs.getBigDecimal(5));
                periferico.setStockPeriferico(rs.getInt(6));
                periferico.setCodigoCategoria(rs.getInt(7));
                listaPerifericos.add(periferico);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return listaPerifericos;
    }

    public int agregar(Perifericos periferico) {
        String sql = "call sp_AgregarPeriferico(?, ?, ?, ?, ?, ?)";
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setString(1, periferico.getNombrePeriferico());
            ps.setString(2, periferico.getMarcaPeriferico());
            ps.setString(3, periferico.getModeloPeriferico());
            ps.setBigDecimal(4, periferico.getPrecioPeriferico());
            ps.setInt(5, periferico.getStockPeriferico());
            ps.setInt(6, periferico.getCodigoCategoria());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return resp;
    }

    public Perifericos listarId(int id) {
        String sql = "call sp_BuscarPeriferico(?)";
        Perifericos periferico = new Perifericos();
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                periferico.setCodigoPeriferico(rs.getInt(1));
                periferico.setNombrePeriferico(rs.getString(2));
                periferico.setMarcaPeriferico(rs.getString(3));
                periferico.setModeloPeriferico(rs.getString(4));
                periferico.setPrecioPeriferico(rs.getBigDecimal(5));
                periferico.setStockPeriferico(rs.getInt(6));
                periferico.setCodigoCategoria(rs.getInt(7));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return periferico;
    }

    public int actualizar(Perifericos periferico) {
        String sql = "call sp_EditarPeriferico(?, ?, ?, ?, ?, ?, ?)";
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, periferico.getCodigoPeriferico());
            ps.setString(2, periferico.getNombrePeriferico());
            ps.setString(3, periferico.getMarcaPeriferico());
            ps.setString(4, periferico.getModeloPeriferico());
            ps.setBigDecimal(5, periferico.getPrecioPeriferico());
            ps.setInt(6, periferico.getStockPeriferico());
            ps.setInt(7, periferico.getCodigoCategoria());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return resp;
    }

    public void eliminar(int id) {
        String sql = "call sp_EliminarPeriferico(?)";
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