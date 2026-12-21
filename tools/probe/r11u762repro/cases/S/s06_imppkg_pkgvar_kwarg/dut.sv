package up;
  class res #(type T=int);
  endclass
  class comp;
  endclass
  res#(byte) pv;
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
