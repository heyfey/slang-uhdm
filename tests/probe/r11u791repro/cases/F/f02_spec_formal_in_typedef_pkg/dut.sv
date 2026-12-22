// a class whose package imports a package parameter typed by a scalar typedef; a typedef of its
// specialization and a formal of it in a second package
package up;
  typedef bit [3:0] ff_t;
  parameter ff_t PA = 1;
endpackage
package a;
  import up::*;
  class C #(int W = 8, int D = 8);
    int x;
  endclass
endpackage
package p;
  import a::*;
  class K; localparam w = 16; endclass
  typedef C #(K::w, 4) cfg_t;
  function automatic void f(cfg_t h);
  endfunction
endpackage
module top;
  import up::*;
  import p::*;
endmodule
