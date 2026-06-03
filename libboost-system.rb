class LibBoostSystem < Formula
  desc "Super-project for modularized Boost"
  homepage "https://www.boost.org/"
  
  # Point directly to your Git repository URL
  url "https://github.com/boostorg/boost.git",
      tag:      "boost-1.91.0-1"

  def install
    # Instructions to compile or install your tool go here
    system "cd boost"
    system "git submodule update --init --recursive --depth 1"
    system "./bootstrap.sh --prefix=#{prefix}"
    system "./b2 --with-system cxxflags=\"-std=c++11\" stage"
    system "./b2 --with-system install"
    
    (lib/"cmake").rmtree
    (include/"boost").rmtree
  end
end

