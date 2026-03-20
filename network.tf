# Création du VPC 
resource "google_compute_network" "vpc" {
  name                    = "sinda-vpc"
  auto_create_subnetworks = false
}

#  Création du subnet
resource "google_compute_subnetwork" "subnet" {
  name          = "sinda-subnet"
  ip_cidr_range = "10.0.1.0/24"
  network       = google_compute_network.vpc.id
  region        = var.region
}

# Firewall pour SSH (Port 22)
resource "google_compute_firewall" "allow_ssh" {
  name    = "allow-ssh"
  network = google_compute_network.vpc.name
  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
  source_ranges = ["0.0.0.0/0"] 
}

# Firewall pour HTTP (Port 80)
resource "google_compute_firewall" "allow_http" {
  name    = "allow-http"
  network = google_compute_network.vpc.name
  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
  source_ranges = ["0.0.0.0/0"]
}