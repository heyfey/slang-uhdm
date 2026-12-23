// a class whose package imports a package parameter typed by a scalar typedef; a typedef of its
// specialization in a second package; a formal of that typedef in a third package that imports all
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
endpackage
package s;
  import up::*;
  import a::*;
  import p::*;
  function automatic void f(cfg_t h);
  endfunction
endpackage
module top;
  import up::*;
  import s::*;
endmodule
