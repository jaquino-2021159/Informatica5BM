<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Periféricos - Fundación Kinal</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <header>
        <nav class="navbar">
            <div class="nav-container">
                <div class="nav-logo">
                    <div class="logo-icon">
                        <i class="fas fa-microchip"></i>
                    </div>
                    <div class="logo-text">
                        <h1>Fundación Kinal</h1>
                        <p class="subtitle">Gestión de Dispositivos Periféricos</p>
                    </div>
                </div>
                <ul class="nav-menu">
                    <li><a href="Controlador?menu=Principal" class="nav-link">
                        <i class="fas fa-home"></i> Inicio
                    </a></li>
                    <li><a href="Controlador?menu=Categorias&accion=Listar" class="nav-link">
                        <i class="fas fa-tags"></i> Categorías
                    </a></li>
                    <li><a href="Controlador?menu=Perifericos&accion=Listar" class="nav-link active">
                        <i class="fas fa-desktop"></i> Periféricos
                    </a></li>
                </ul>
                <div class="nav-toggle">
                    <span></span>
                    <span></span>
                    <span></span>
                </div>
            </div>
        </nav>
    </header>

    <main>
        <section class="page-header">
            <div class="page-header-background">
                <div class="header-particles"></div>
            </div>
            <div class="container">
                <div class="breadcrumb">
                    <a href="Controlador?menu=Principal"><i class="fas fa-home"></i> Inicio</a>
                    <i class="fas fa-chevron-right"></i>
                    <span>Periféricos</span>
                </div>
                <div class="page-title">
                    <div class="title-icon">
                        <i class="fas fa-desktop"></i>
                    </div>
                    <div class="title-content">
                        <h2>Gestión de Periféricos</h2>
                        <p>Administra el inventario completo de dispositivos periféricos</p>
                    </div>
                </div>
            </div>
        </section>

        <section class="content">
            <div class="container">
                <div class="form-section">
                    <div class="section-header">
                        <h3><i class="fas fa-plus-circle"></i> Gestionar Periférico</h3>
                        <p>Completa todos los campos para agregar o editar un dispositivo periférico</p>
                    </div>
                    <form class="peripheral-form" action="Controlador?menu=Perifericos" method="POST">
                        <input type="hidden" id="codigo-periferico" name="codigo-periferico" value="${perifericoSeleccionado.codigoPeriferico}" />
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label for="nombre-periferico">
                                    <i class="fas fa-desktop"></i> Nombre del Periférico
                                </label>
                                <input type="text" id="nombre-periferico" name="nombre-periferico" 
                                        required value="${perifericoSeleccionado.nombrePeriferico}" 
                                        placeholder="Ej: Mouse Gamer RGB" />
                                <span class="form-helper">Nombre descriptivo del dispositivo</span>
                            </div>
                            <div class="form-group">
                                <label for="marca-periferico">
                                    <i class="fas fa-copyright"></i> Marca
                                </label>
                                <input type="text" id="marca-periferico" name="marca-periferico" 
                                        required value="${perifericoSeleccionado.marcaPeriferico}" 
                                        placeholder="Ej: Logitech" />
                                <span class="form-helper">Marca del fabricante</span>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="modelo-periferico">
                                    <i class="fas fa-code"></i> Modelo
                                </label>
                                <input type="text" id="modelo-periferico" name="modelo-periferico" 
                                        required value="${perifericoSeleccionado.modeloPeriferico}" 
                                        placeholder="Ej: G502 HERO" />
                                <span class="form-helper">Modelo específico del dispositivo</span>
                            </div>
                            <div class="form-group">
                                <label for="precio-periferico">
                                    <i class="fas fa-dollar-sign"></i> Precio (Q)
                                </label>
                                <input type="number" id="precio-periferico" name="precio-periferico" 
                                        step="0.01" min="0" required value="${perifericoSeleccionado.precioPeriferico}"
                                        placeholder="0.00" />
                                <span class="form-helper">Precio en quetzales</span>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="stock-periferico">
                                    <i class="fas fa-boxes"></i> Stock
                                </label>
                                <input type="number" id="stock-periferico" name="stock-periferico" 
                                        min="0" required value="${perifericoSeleccionado.stockPeriferico}"
                                        placeholder="0" />
                                <span class="form-helper">Cantidad disponible en inventario</span>
                            </div>
                            <div class="form-group">
                                <label for="codigo-categoria">
                                    <i class="fas fa-tags"></i> Categoría
                                </label>
                                <select id="codigo-categoria" name="codigo-categoria" required>
                                    <option value="">Seleccione una categoría</option>
                                    <c:forEach var="categoria" items="${categorias}">
                                        <option value="${categoria.codigoCategoria}" 
                                                ${perifericoSeleccionado.codigoCategoria == categoria.codigoCategoria ? 'selected' : ''}>
                                            ${categoria.nombreCategoria}
                                        </option>
                                    </c:forEach>
                                </select>
                                <span class="form-helper">Categoría a la que pertenece</span>
                            </div>
                        </div>

                        <div class="form-actions">
                            <button class="btn btn-primary" name="accion" value="Agregar">
                                <i class="fas fa-plus"></i> Agregar Periférico
                            </button>
                            <button class="btn btn-success" name="accion" value="Actualizar">
                                <i class="fas fa-edit"></i> Actualizar Periférico
                            </button>
                        </div>
                    </form>
                </div>

                <div class="search-section">
                    <div class="section-header">
                        <h3><i class="fas fa-search"></i> Buscar Periférico</h3>
                        <p>Encuentra rápidamente un periférico por su ID</p>
                    </div>
                    <form action="Controlador" method="GET" class="search-form">
                        <input type="hidden" name="menu" value="Perifericos" />
                        <div class="search-input-group">
                            <div class="input-with-icon">
                                <i class="fas fa-search"></i>
                                <input type="text" placeholder="Buscar por ID..." name="id" class="search-input" />
                            </div>
                            <button type="submit" class="btn btn-primary" name="accion" value="Buscar">
                                <i class="fas fa-search"></i> Buscar
                            </button>
                        </div>
                    </form>
                </div>

                <div class="table-section">
                    <div class="section-header">
                        <h3><i class="fas fa-list"></i> Inventario de Periféricos</h3>
                        <p>Todos los dispositivos periféricos registrados en el sistema</p>
                    </div>

                    <div class="table-controls">
                        <div class="table-info">
                            <span class="info-badge">
                                <i class="fas fa-info-circle"></i>
                                Total de periféricos: <strong>${perifericos.size()}</strong>
                            </span>
                        </div>
                        <div class="table-filters">
                            <div class="filter-group">
                                <label>Filtrar por stock:</label>
                                <select class="filter-select">
                                    <option value="todos">Todos</option>
                                    <option value="alto">Stock Alto (&gt;20)</option>
                                    <option value="medio">Stock Medio (5-20)</option>
                                    <option value="bajo">Stock Bajo (&lt;5)</option>
                                </select>
                            </div>
                        </div>
                    </div>

                    <div class="table-container">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th><i class="fas fa-hashtag"></i> Código</th>
                                    <th><i class="fas fa-desktop"></i> Nombre</th>
                                    <th><i class="fas fa-copyright"></i> Marca</th>
                                    <th><i class="fas fa-code"></i> Modelo</th>
                                    <th><i class="fas fa-dollar-sign"></i> Precio</th>
                                    <th><i class="fas fa-boxes"></i> Stock</th>
                                    <th><i class="fas fa-tags"></i> Categoría</th>
                                    <th><i class="fas fa-cogs"></i> Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="periferico" items="${perifericos}">
                                    <tr>
                                        <td>
                                            <span class="code-badge">${periferico.codigoPeriferico}</span>
                                        </td>
                                        <td>
                                            <div class="product-name">
                                                <i class="fas fa-desktop"></i>
                                                <strong>${periferico.nombrePeriferico}</strong>
                                            </div>
                                        </td>
                                        <td>
                                            <span class="brand-text">${periferico.marcaPeriferico}</span>
                                        </td>
                                        <td>
                                            <span class="model-text">${periferico.modeloPeriferico}</span>
                                        </td>
                                        <td>
                                            <span class="price-text">Q${periferico.precioPeriferico}</span>
                                        </td>
                                        <td>
                                            <span class="stock-badge ${periferico.stockPeriferico > 20 ? 'stock-high' : periferico.stockPeriferico > 5 ? 'stock-medium' : 'stock-low'}">
                                                <i class="fas fa-boxes"></i>
                                                ${periferico.stockPeriferico}
                                            </span>
                                        </td>
                                        <td>
                                            <span class="category-badge">
                                                <i class="fas fa-tag"></i>
                                                ${periferico.codigoCategoria}
                                            </span>
                                        </td>
                                        <td>
                                            <div class="action-buttons">
                                                <a href="Controlador?menu=Perifericos&accion=Cargar&id=${periferico.codigoPeriferico}" 
                                                   class="btn btn-edit" title="Editar periférico">
                                                       <i class="fas fa-edit"></i>
                                                </a>
                                                <a href="Controlador?menu=Perifericos&accion=Eliminar&id=${periferico.codigoPeriferico}" 
                                                   class="btn btn-delete" title="Eliminar periférico"
                                                   onclick="return confirm('¿Estás seguro de eliminar este periférico?')">
                                                       <i class="fas fa-trash"></i>
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty perifericos}">
                                    <tr>
                                        <td colspan="8" class="empty-state">
                                            <div class="empty-content">
                                                <i class="fas fa-desktop"></i>
                                                <h4>No hay periféricos registrados</h4>
                                                <p>Agrega tu primer periférico usando el formulario superior</p>
                                            </div>
                                        </td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <footer>
        <div class="container">
            <div class="footer-content">
                <div class="footer-logo">
                    <i class="fas fa-microchip"></i>
                    <span>Fundación Kinal</span>
                </div>
                <p>&copy; 2025 Fundación Kinal - Realizado por Jorge Aquino</p>
            </div>
        </div>
    </footer>
</body>
</html>