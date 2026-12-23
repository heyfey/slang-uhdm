// r11u509 G/r18: explicit generate region items (Surelog v1.88 compiles every item)
// The grid and its README: tools/probe/r11u509repro/README.md.
module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, output [n_p-1:0] o, output [n_p-1:0] p);
  if (n_p > 3) begin : pre
    assign o = a;
  end
generate
  assign p = a;
endgenerate
  if (n_p > 1) begin : post
    assign o = ~a;
  end
endmodule
module top; endmodule
