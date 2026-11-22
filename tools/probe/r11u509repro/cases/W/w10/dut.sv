module dut #(w_p) (input [w_p-1:0] a, output [w_p-1:0] o);
  if (w_p > 1) begin : g
    assign o = w_p'(a);
  end
endmodule
module top; endmodule
