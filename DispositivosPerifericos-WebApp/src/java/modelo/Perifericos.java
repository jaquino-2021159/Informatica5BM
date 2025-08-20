package modelo;

import java.io.Serializable;
import java.math.BigDecimal;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name = "Perifericos")
public class Perifericos implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "codigoPeriferico")
    private Integer codigoPeriferico;
    @Column(name = "nombrePeriferico")
    private String nombrePeriferico;
    @Column(name = "marcaPeriferico")
    private String marcaPeriferico;
    @Column(name = "modeloPeriferico")
    private String modeloPeriferico;
    @Column(name = "precioPeriferico")
    private BigDecimal precioPeriferico;
    @Column(name = "stockPeriferico")
    private Integer stockPeriferico;
    @Column(name = "codigoCategoria")
    private Integer codigoCategoria;

    public Perifericos() {
    }

    public Perifericos(String nombrePeriferico, String marcaPeriferico, String modeloPeriferico, BigDecimal precioPeriferico, Integer stockPeriferico, Integer codigoCategoria) {
        this.nombrePeriferico = nombrePeriferico;
        this.marcaPeriferico = marcaPeriferico;
        this.modeloPeriferico = modeloPeriferico;
        this.precioPeriferico = precioPeriferico;
        this.stockPeriferico = stockPeriferico;
        this.codigoCategoria = codigoCategoria;
    }

    public Perifericos(Integer codigoPeriferico, String nombrePeriferico, String marcaPeriferico, String modeloPeriferico, BigDecimal precioPeriferico, Integer stockPeriferico, Integer codigoCategoria) {
        this.codigoPeriferico = codigoPeriferico;
        this.nombrePeriferico = nombrePeriferico;
        this.marcaPeriferico = marcaPeriferico;
        this.modeloPeriferico = modeloPeriferico;
        this.precioPeriferico = precioPeriferico;
        this.stockPeriferico = stockPeriferico;
        this.codigoCategoria = codigoCategoria;
    }
    
    
    public Integer getCodigoPeriferico() {
        return codigoPeriferico;
    }

    public void setCodigoPeriferico(Integer codigoPeriferico) {
        this.codigoPeriferico = codigoPeriferico;
    }

    public String getNombrePeriferico() {
        return nombrePeriferico;
    }

    public void setNombrePeriferico(String nombrePeriferico) {
        this.nombrePeriferico = nombrePeriferico;
    }

    public String getMarcaPeriferico() {
        return marcaPeriferico;
    }

    public void setMarcaPeriferico(String marcaPeriferico) {
        this.marcaPeriferico = marcaPeriferico;
    }

    public String getModeloPeriferico() {
        return modeloPeriferico;
    }

    public void setModeloPeriferico(String modeloPeriferico) {
        this.modeloPeriferico = modeloPeriferico;
    }

    public BigDecimal getPrecioPeriferico() {
        return precioPeriferico;
    }

    public void setPrecioPeriferico(BigDecimal precioPeriferico) {
        this.precioPeriferico = precioPeriferico;
    }

    public Integer getStockPeriferico() {
        return stockPeriferico;
    }

    public void setStockPeriferico(Integer stockPeriferico) {
        this.stockPeriferico = stockPeriferico;
    }

    public Integer getCodigoCategoria() {
        return codigoCategoria;
    }

    public void setCodigoCategoria(Integer codigoCategoria) {
        this.codigoCategoria = codigoCategoria;
    }

    @Override
    public String toString() {
        return "Perifericos{" + "codigoPeriferico=" + codigoPeriferico + ", nombrePeriferico=" + nombrePeriferico + ", marcaPeriferico=" + marcaPeriferico + ", modeloPeriferico=" + modeloPeriferico + ", precioPeriferico=" + precioPeriferico + ", stockPeriferico=" + stockPeriferico + ", codigoCategoria=" + codigoCategoria + '}';
    }
}