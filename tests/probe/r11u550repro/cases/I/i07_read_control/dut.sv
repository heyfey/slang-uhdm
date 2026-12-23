// r11u550 I/i07: control, the same index in a READ.
module dut(input logic [5:0] ra, output logic [15:0] q);
  logic [15:0] mem [8];
  assign mem[0] = 16'h1;
  assign q = mem[ra[3 +: 3]];
endmodule
