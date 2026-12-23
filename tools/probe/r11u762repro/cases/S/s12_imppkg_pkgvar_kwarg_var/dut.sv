package up;
  class res #(type T=int);
  endclass
  var res#(byte) pv;
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::res#(byte) c;
  initial begin
    ap::k = 1;
    c = new;
  end
endmodule
