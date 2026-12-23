package up;
  class res #(type T=int);
  endclass
  res#(int) tmp;
endpackage
package bp;
  import up::*;
  int j;
endpackage
package cp;
  import up::*;
  import bp::*;
  int k;
endpackage
module top;
endmodule
