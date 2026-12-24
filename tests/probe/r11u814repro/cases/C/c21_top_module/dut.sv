module top #(parameter P = 3) (input b, output [15:0] o);
  assign o = {1'b1 << P, 1'b0};
endmodule
