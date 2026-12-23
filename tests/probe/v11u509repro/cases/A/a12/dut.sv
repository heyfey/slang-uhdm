module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
  logic [n_p-1:0] q;
generate
  assign o = a;
  for (genvar i = 0; i < n_p; i++) begin : s
    assign q[i] = a[i];
  end
  assign p = q;
endgenerate
endmodule
module top; endmodule
