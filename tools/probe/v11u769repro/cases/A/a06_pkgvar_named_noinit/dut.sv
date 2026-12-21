package up;
  class q #(type T=int, type U=int);
  endclass
  q#(.T(int)) pv;
endpackage
module top;
  import up::*;
endmodule
