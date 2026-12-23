module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
  logic [n_p-1:0] q;
generate
  genvar i;
  assign o = a;
  for (i = 0; i < n_p; i++) begin : s
    assign q[i] = a[i];
  end
  begin : blk2
    assign p = q;
  end
endgenerate
endmodule
module top; endmodule
