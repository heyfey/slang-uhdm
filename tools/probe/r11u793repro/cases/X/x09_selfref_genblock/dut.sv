package up;
  class q #(type T=int, type U=int);
    q#(T, U) next;
  endclass
endpackage
module top;
  import up::*;
  for (genvar g = 0; g < 3; g++) begin : gb
    q#(int) x;
  end
endmodule
