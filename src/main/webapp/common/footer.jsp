</main> <!-- Close main container started in header.jsp -->

<footer class="bg-dark text-light pt-5 mt-auto">
  <div class="container">
    <div class="row text-center text-md-start">
      <div class="col-md-4 mb-4">
        <h5 class="text-uppercase mb-3">About ElderMeds</h5>
        <p>Connecting medicine donors with old age homes to ensure timely and safe delivery of essential medicines.</p>
      </div>
      <div class="col-md-4 mb-4">
        <h5 class="text-uppercase mb-3">Quick Links</h5>
        <ul class="list-unstyled">
          <li><a href="<%=request.getContextPath()%>/index.jsp" class="text-light text-decoration-none">Home</a></li>
          <li><a href="<%=request.getContextPath()%>/common/profile.jsp" class="text-light text-decoration-none">Profile</a></li>
          
          <li><a href="<%=request.getContextPath()%>/LogoutServlet" class="text-light text-decoration-none">Logout</a></li>
        </ul>
      </div>
      <div class="col-md-4 mb-4">
        <h5 class="text-uppercase mb-3">Subscribe to Newsletter</h5>
        <form class="d-flex" action="#" method="post">
          <input type="email" class="form-control me-2" placeholder="Email address" required>
          <button type="submit" class="btn btn-primary">Subscribe</button>
        </form>
      </div>
    </div>
    
    <hr class="bg-light" />
    
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-center pb-3">
      <small>© 2025 ElderMeds. All rights reserved.</small>
      <div>
        <a href="#" class="text-light me-3" title="Facebook"><i class="bi bi-facebook fs-4"></i></a>
        <a href="#" class="text-light me-3" title="Twitter"><i class="bi bi-twitter fs-4"></i></a>
        <a href="#" class="text-light me-3" title="Instagram"><i class="bi bi-instagram fs-4"></i></a>
        <a href="#" class="text-light" title="LinkedIn"><i class="bi bi-linkedin fs-4"></i></a>
      </div>
    </div>
  </div>
</footer>

<!-- Bootstrap Icons CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />

<!-- Bootstrap JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
