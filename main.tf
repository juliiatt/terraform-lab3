# VPC network
resource "google_compute_network" "vpc_network" {
  name                    = "vpc-lab3-var08"
  auto_create_subnetworks = false
}

# Subnet A
resource "google_compute_subnetwork" "subnet_a" {
  name          = "subnet-a-lab3-var08"
  ip_cidr_range = "10.8.10.0/24"
  region        = "europe-central2"
  network       = google_compute_network.vpc_network.id
}

# Subnet B
resource "google_compute_subnetwork" "subnet_b" {
  name          = "subnet-b-lab3-var08"
  ip_cidr_range = "10.8.20.0/24"
  region        = "europe-central2"
  network       = google_compute_network.vpc_network.id
}

# Firewall rule for SSH
resource "google_compute_firewall" "allow_ssh" {
  name    = "allow-ssh-var08"
  network = google_compute_network.vpc_network.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
}

# Firewall rule for Web
resource "google_compute_firewall" "allow_web" {
  name    = "allow-web-8000"
  network = google_compute_network.vpc_network.name

  allow {
    protocol = "tcp"
    ports    = ["8000"]
  }

  source_ranges = ["0.0.0.0/0"]
}

# VM instance
resource "google_compute_instance" "web_server" {
  name         = "web-server-lab3-var08"
  machine_type = "e2-micro"
  zone         = "europe-central2-a"

  tags = ["web", "lab3"]

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
    }
  }

  network_interface {
    network    = google_compute_network.vpc_network.id
    subnetwork = google_compute_subnetwork.subnet_a.id

    access_config {}
  }

  metadata_startup_script = file("scripts/bootstrap.sh")
}

