// r11u796 residue: the master's held-out cell of pass 791 (y02), package parameters reached over several import routes
package up;
  typedef bit [3:0] ff_t;
  typedef ff_t gg_t;
  typedef logic signed [5:0] sl_t;
  parameter ff_t PA = 1;
  parameter gg_t PB = 2;
  localparam sl_t PC = -3;
endpackage
package a;
  import up::*;
  class C #(int W = 8, type T = int);
    T x;
  endclass
  class D #(int N = 2) extends C #(N, bit);
  endclass
endpackage
package p;
  import a::*;
  typedef C #(16, byte) cfg_t;
  typedef D #(3) dd_t;
endpackage
package s;
  import up::*;
  import p::*;
  class E;
    cfg_t h;
    dd_t d;
  endclass
  function automatic void f(cfg_t c, dd_t d);
  endfunction
endpackage
package r;
  import s::*;
  import p::*;
  function automatic void g(dd_t d);
  endfunction
endpackage
module top;
  import s::*;
  import up::*;
  ff_t v;
  initial v = PA;
endmodule
