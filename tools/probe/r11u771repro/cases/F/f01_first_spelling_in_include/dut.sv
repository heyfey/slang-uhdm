package up;
  class res #(type T=int);
  endclass
endpackage
`include "inc.svh"
module top;
  up::res#(int) r;
endmodule
