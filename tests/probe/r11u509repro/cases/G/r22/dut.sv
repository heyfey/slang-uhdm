// r11u509 G/r22: explicit generate region items (Surelog v1.88 compiles every item)
// The grid and its README: tools/probe/r11u509repro/README.md.
module dut #(parameter n_p = 2) (input [n_p-1:0] a, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  genvar i;
  for (i = 0; i < n_p; i++) begin : f
    assign p[i] = a[i];
  end
  assign o = a;
endgenerate
endmodule
module top; dut u(.a(2'b01), .o(), .p()); endmodule
