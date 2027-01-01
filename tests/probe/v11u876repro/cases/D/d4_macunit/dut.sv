`define T 2ns
module m(input clk, input go, input a, input b, output w, output w2, output w3);
  logic x; parameter P = 3;
  initial begin
    #`T x = 1;
  end
endmodule
