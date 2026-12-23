module sub #(parameter int W = 8);
  class A #(int N = W);
    bit [N-1:0] v;
  endclass
endmodule
module top;
  sub #(4) u();
endmodule
