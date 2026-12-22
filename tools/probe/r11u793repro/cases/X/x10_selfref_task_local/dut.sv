package up;
  class q #(type T=int, type U=int);
    q#(T, U) next;
  endclass
endpackage
module top;
  import up::*;
  initial begin
    q#(int) x;
    x = new;
  end
endmodule
