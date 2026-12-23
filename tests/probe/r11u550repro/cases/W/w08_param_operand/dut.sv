// r11u550 W/w08: a 64-bit-or-wider size cast of a parameter, read by a
// cont_assign (CastSize64's shape, Surelog v1.88 keeps every operand bit).
module dut (input logic [63:0] a, output logic [63:0] o, output logic [63:0] o2, output logic [127:0] o3);
  localparam int unsigned BS = 512;
  localparam bit [63:0] C64 = 64'(BS);
  localparam bit [63:0] C65 = 65'(BS);
  localparam bit [127:0] C128 = 128'(BS);
  localparam bit [63:0] D64 = 64'(BS) + 64'd256;
  assign o  = a + C64 + C65;
  assign o2 = D64;
  assign o3 = C128;
endmodule
