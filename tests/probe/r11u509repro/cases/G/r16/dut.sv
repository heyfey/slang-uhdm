// r11u509 G/r16: explicit generate region items (Surelog v1.88 compiles every item)
// The grid and its README: tools/probe/r11u509repro/README.md.
module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  if (n_p > 1) begin : g
    assign p = a;
  end else begin : h
    assign p = ~a;
  end
  assign o = a;
endgenerate
endmodule
module top; endmodule
