# Création d'une IP public
resource "google_compute_address" "static_ip" {
  name = "sinda-static-ip"
}

# Création de la VM CE
resource "google_compute_instance" "web_server" {
  name         = "sinda-web-server"
  machine_type = "e2-micro"
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {
      nat_ip = google_compute_address.static_ip.address
    }
  }

  # Injection de la clé SSH
  metadata = {
    ssh-keys = "${var.ssh_user}:${file("~/.ssh/id_ed25519.pub")}"
  }
}