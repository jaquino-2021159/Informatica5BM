<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Categorías - Fundación Kinal</title>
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
                    <li><a href="Controlador?menu=Categorias&accion=Listar" class="nav-link active">
                        <i class="fas fa-tags"></i> Categorías
                    </a></li>
                    <li><a href="Controlador?menu=Perifericos&accion=Listar" class="nav-link">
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
                    <span>Categorías</span>
                </div>
                <div class="page-title">
                    <div class="title-icon">
                        <i class="fas fa-tags"></i>
                    </div>
                    <div class="title-content">
                        <h2>Gestión de Categorías</h2>
                        <p>Administra las diferentes categorías de dispositivos periféricos</p>
                    </div>
                </div>
            </div>
        </section>

        <section class="content">
            <div class="container">
                <div class="content-grid">
                    <div class="form-section">
                        <div class="section-header">
                            <h3><i class="fas fa-plus-circle"></i> Gestionar Categoría</h3>
                            <p>Completa el formulario para agregar o editar una categoría</p>
                        </div>
                        <form class="category-form" action="Controlador?menu=Categorias" method="POST">
                            <input type="hidden" id="codigo-categoria" name="codigo-categoria" value="${categoriaSeleccionada.codigoCategoria}" />
                            
                            <div class="form-group">
                                <label for="nombre-categoria">
                                    <i class="fas fa-tag"></i> Nombre de la Categoría
                                </label>
                                <input type="text" id="nombre-categoria" name="nombre-categoria" 
                                       required maxlength="50" value="${categoriaSeleccionada.nombreCategoria}"
                                       placeholder="Ej: Periféricos de Entrada">
                                <span class="form-helper">Máximo 50 caracteres</span>
                            </div>
                            
                            <div class="form-group">
                                <label for="descripcion-categoria">
                                    <i class="fas fa-align-left"></i> Descripción
                                </label>
                                <textarea id="descripcion-categoria" name="descripcion-categoria" 
                                                  maxlength="100" rows="3" required 
                                                  placeholder="Describe brevemente esta categoría...">${categoriaSeleccionada.descripcionCategoria}</textarea>
                                <span class="form-helper">Máximo 100 caracteres</span>
                            </div>
                            
                            <div class="form-actions">
                                <button type="submit" class="btn btn-primary" name="accion" value="Agregar">
                                    <i class="fas fa-plus"></i> Agregar Categoría
                                </button>
                                <button type="submit" class="btn btn-success" name="accion" value="Actualizar">
                                    <i class="fas fa-edit"></i> Actualizar Categoría
                                </button>
                            </div>
                        </form>
                    </div>

                    <div class="search-section">
                        <div class="section-header">
                            <h3><i class="fas fa-search"></i> Buscar Categoría</h3>
                            <p>Encuentra rápidamente una categoría por su ID</p>
                        </div>
                        <form action="Controlador" method="GET" class="search-form">
                            <input type="hidden" name="menu" value="Categorias" />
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
                </div>

                <div class="table-section">
                    <div class="section-header">
                        <h3><i class="fas fa-list"></i> Listado de Categorías</h3>
                        <p>Todas las categorías registradas en el sistema</p>
                    </div>
                    
                    <div class="table-controls">
                        <div class="table-info">
                            <span class="info-badge">
                                <i class="fas fa-info-circle"></i>
                                Total de categorías: <strong>${categorias.size()}</strong>
                            </span>
                        </div>
                    </div>

                    <div class="table-container">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th><i class="fas fa-hashtag"></i> Código</th>
                                    <th><i class="fas fa-tag"></i> Nombre de Categoría</th>
                                    <th><i class="fas fa-align-left"></i> Descripción</th>
                                    <th><i class="fas fa-cogs"></i> Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="categoria" items="${categorias}">
                                    <tr>
                                        <td>
                                            <span class="code-badge">${categoria.codigoCategoria}</span>
                                        </td>
                                        <td>
                                            <div class="category-name">
                                                <i class="fas fa-folder"></i>
                                                <strong>${categoria.nombreCategoria}</strong>
                                            </div>
                                        </td>
                                        <td>
                                            <span class="description-text">${categoria.descripcionCategoria}</span>
                                        </td>
                                        <td>
                                            <div class="action-buttons">
                                                <a href="Controlador?menu=Categorias&accion=Cargar&id=${categoria.codigoCategoria}" 
                                                   class="btn btn-edit" title="Editar categoría">
                                                    <i class="fas fa-edit"></i>
                                                </a>
                                                <a href="Controlador?menu=Categorias&accion=Eliminar&id=${categoria.codigoCategoria}" 
                                                   class="btn btn-delete" title="Eliminar categoría"
                                                   onclick="return confirm('¿Estás seguro de eliminar esta categoría?')">
                                                    <i class="fas fa-trash"></i>
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty categorias}">
                                    <tr>
                                        <td colspan="4" class="empty-state">
                                            <div class="empty-content">
                                                <i class="fas fa-folder-open"></i>
                                                <h4>No hay categorías registradas</h4>
                                                <p>Agrega tu primera categoría usando el formulario superior</p>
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