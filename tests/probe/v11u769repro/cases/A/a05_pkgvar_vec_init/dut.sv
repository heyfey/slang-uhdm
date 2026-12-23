package up;
  class q #(type T=int, type U=int);
  endclass
  q#(logic [7:0]) pv = new;
endpackage
module top;
  import up::*;
endmodule
