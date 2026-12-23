package up;
  typedef logic signed [63:0] it_t;
  class res #(type T=int);
  endclass
  class comp;
  endclass
  res#(it_t) pv;
endpackage
package ap;
  import up::*;
  class mycomp extends comp;
  endclass
endpackage
module top;
  ap::mycomp c;
  initial c = new;
endmodule
