<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fundación Kinal - Gestión de Dispositivos Periféricos</title>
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
                    <li><a href="Controlador?menu=Principal" class="nav-link active">
                        <i class="fas fa-home"></i> Inicio
                    </a></li>
                    <li><a href="Controlador?menu=Categorias&accion=Listar" class="nav-link">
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
        <section class="hero">
            <div class="hero-background">
                <div class="hero-particles"></div>
            </div>
            <div class="hero-content">
                <div class="hero-badge">
                    <i class="fas fa-award"></i>
                    Sistema Profesional de Gestión
                </div>
                <h2>Sistema de Gestión de Dispositivos Periféricos</h2>
                <p>Administra eficientemente el inventario de dispositivos periféricos con una interfaz moderna y funcional. Organiza por categorías con información detallada de cada producto.</p>
                <div class="hero-stats">
                    <div class="hero-stat">
                        <div class="stat-icon">
                            <i class="fas fa-boxes"></i>
                        </div>
                        <div class="stat-text">
                            <span class="stat-number">500+</span>
                            <span class="stat-label">Productos</span>
                        </div>
                    </div>
                    <div class="hero-stat">
                        <div class="stat-icon">
                            <i class="fas fa-layer-group"></i>
                        </div>
                        <div class="stat-text">
                            <span class="stat-number">15+</span>
                            <span class="stat-label">Categorías</span>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="features">
            <div class="container">
                <div class="section-header">
                    <span class="section-badge">Características</span>
                    <h2>Funcionalidades del Sistema</h2>
                    <p>Descubre todas las herramientas disponibles para gestionar tu inventario</p>
                </div>
                <div class="features-grid">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-tags feature-icon-main"></i>
                        </div>
                        <h3>Gestión de Categorías</h3>
                        <p>Organiza los dispositivos periféricos en categorías específicas para facilitar su clasificación, búsqueda y administración eficiente.</p>
                        <div class="feature-benefits">
                            <span class="benefit"><i class="fas fa-check"></i> Clasificación intuitiva</span>
                            <span class="benefit"><i class="fas fa-check"></i> Búsqueda rápida</span>
                            <span class="benefit"><i class="fas fa-check"></i> Gestión completa</span>
                        </div>
                        <a href="Controlador?menu=Categorias&accion=Listar" class="btn btn-primary">
                            <i class="fas fa-arrow-right"></i> Ver Categorías
                        </a>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-desktop feature-icon-main"></i>
                        </div>
                        <h3>Inventario de Periféricos</h3>
                        <p>Administra el catálogo completo de dispositivos con información detallada de marca, modelo, precio, stock y mucho más.</p>
                        <div class="feature-benefits">
                            <span class="benefit"><i class="fas fa-check"></i> Control de stock</span>
                            <span class="benefit"><i class="fas fa-check"></i> Información detallada</span>
                            <span class="benefit"><i class="fas fa-check"></i> Reportes automáticos</span>
                        </div>
                        <a href="Controlador?menu=Perifericos&accion=Listar" class="btn btn-primary">
                            <i class="fas fa-arrow-right"></i> Ver Periféricos
                        </a>
                    </div>
                </div>
            </div>
        </section>

        <section class="database-info">
            <div class="container">
                <div class="section-header">
                    <span class="section-badge">Arquitectura</span>
                    <h2>Estructura de la Base de Datos</h2>
                    <p>Sistema robusto y escalable con estructura relacional optimizada</p>
                </div>
                <div class="db-grid">
                    <div class="db-table">
                        <div class="db-table-header">
                            <i class="fas fa-table"></i>
                            <h3>Tabla: Categorías</h3>
                        </div>
                        <div class="db-fields">
                            <div class="db-field">
                                <span class="field-icon primary-key"><i class="fas fa-key"></i></span>
                                <div class="field-info">
                                    <strong>codigoCategoria</strong>
                                    <span class="field-type">Primary Key (auto_increment)</span>
                                </div>
                            </div>
                            <div class="db-field">
                                <span class="field-icon"><i class="fas fa-font"></i></span>
                                <div class="field-info">
                                    <strong>nombreCategoria</strong>
                                    <span class="field-type">Nombre de la categoría</span>
                                </div>
                            </div>
                            <div class="db-field">
                                <span class="field-icon"><i class="fas fa-align-left"></i></span>
                                <div class="field-info">
                                    <strong>descripcionCategoria</strong>
                                    <span class="field-type">Descripción detallada</span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="db-table">
                        <div class="db-table-header">
                            <i class="fas fa-table"></i>
                            <h3>Tabla: Periféricos</h3>
                        </div>
                        <div class="db-fields">
                            <div class="db-field">
                                <span class="field-icon primary-key"><i class="fas fa-key"></i></span>
                                <div class="field-info">
                                    <strong>codigoPeriferico</strong>
                                    <span class="field-type">Primary Key (auto_increment)</span>
                                </div>
                            </div>
                            <div class="db-field">
                                <span class="field-icon"><i class="fas fa-font"></i></span>
                                <div class="field-info">
                                    <strong>nombrePeriferico</strong>
                                    <span class="field-type">Nombre del dispositivo</span>
                                </div>
                            </div>
                            <div class="db-field">
                                <span class="field-icon"><i class="fas fa-copyright"></i></span>
                                <div class="field-info">
                                    <strong>marcaPeriferico</strong>
                                    <span class="field-type">Marca del producto</span>
                                </div>
                            </div>
                            <div class="db-field">
                                <span class="field-icon"><i class="fas fa-code"></i></span>
                                <div class="field-info">
                                    <strong>modeloPeriferico</strong>
                                    <span class="field-type">Modelo específico</span>
                                </div>
                            </div>
                            <div class="db-field">
                                <span class="field-icon"><i class="fas fa-dollar-sign"></i></span>
                                <div class="field-info">
                                    <strong>precioPeriferico</strong>
                                    <span class="field-type">Precio del dispositivo</span>
                                </div>
                            </div>
                            <div class="db-field">
                                <span class="field-icon"><i class="fas fa-boxes"></i></span>
                                <div class="field-info">
                                    <strong>stockPeriferico</strong>
                                    <span class="field-type">Cantidad en inventario</span>
                                </div>
                            </div>
                            <div class="db-field">
                                <span class="field-icon foreign-key"><i class="fas fa-link"></i></span>
                                <div class="field-info">
                                    <strong>codigoCategoria</strong>
                                    <span class="field-type">Foreign Key</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="cta-section">
            <div class="container">
                <div class="cta-content">
                    <h3>¿Listo para comenzar?</h3>
                    <p>Empieza a gestionar tu inventario de manera profesional</p>
                    <div class="cta-buttons">
                        <a href="Controlador?menu=Categorias&accion=Listar" class="btn btn-primary">
                            <i class="fas fa-tags"></i> Gestionar Categorías
                        </a>
                        <a href="Controlador?menu=Perifericos&accion=Listar" class="btn btn-secondary">
                            <i class="fas fa-desktop"></i> Ver Inventario
                        </a>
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