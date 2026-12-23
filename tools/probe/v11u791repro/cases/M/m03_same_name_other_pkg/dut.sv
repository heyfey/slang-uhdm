// v11u791 grid M: m03_same_name_other_pkg
package p1;
  typedef bit [3:0] ff_t;
endpackage
package up;
  typedef p1::ff_t ff_t;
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
  typedef C #(16, 4) cfg_t;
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
