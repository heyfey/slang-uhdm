// v11u791 grid M: m04_class_prop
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
  typedef C #(16, 4) cfg_t;
endpackage
package s;
  import up::*;
  import a::*;
  import p::*;
  class E;
    cfg_t h;
  endclass
endpackage
module top;
  import up::*;
  import s::*;
endmodule
