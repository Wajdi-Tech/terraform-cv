Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/jammy64"

  # VM1
  config.vm.define "vm1" do |vm1|
    vm1.vm.hostname = "vm1"
    # Port forwarding: Docker container port 80 → Ubuntu host port 30080
    vm1.vm.network "forwarded_port", guest: 80, host: 30080
  end

  # VM2
  config.vm.define "vm2" do |vm2|
    vm2.vm.hostname = "vm2"
    # Port forwarding: Docker container port 80 → Ubuntu host port 30081
    vm2.vm.network "forwarded_port", guest: 80, host: 30081
  end
end

