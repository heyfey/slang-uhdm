module top;
  class q #(type T=int, type U=int);
    q#(T, U) next;
  endclass
  q#(int) x;
  initial x = new;
endmodule
