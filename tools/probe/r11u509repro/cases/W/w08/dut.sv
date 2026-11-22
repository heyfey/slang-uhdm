module dut #(w_p) (input [w_p-1:0] a, output [w_p-1:0] o);
  assign o = w_p'(a + 1'b1);
endmodule
module top; endmodule
