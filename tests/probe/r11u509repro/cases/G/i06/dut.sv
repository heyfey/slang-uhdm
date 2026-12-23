// r11u509 G/i06: explicit generate region items (Surelog v1.88 compiles every item)
// The grid and its README: tools/probe/r11u509repro/README.md.
module dut #(parameter n_p = 2) (input [n_p-1:0] a, output [n_p-1:0] o);
  logic [n_p-1:0] r;
generate
  genvar i;
  for (i = 0; i < n_p; i++)
    begin: stage
      assign r[i] = a[i];
    end
  assign o = r;
endgenerate
endmodule
module top; dut u(.a(), .o()); endmodule
