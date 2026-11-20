// r11u495 grid SX, cell sx02: $unit-scope parameter sizing module variables
// (cross-scope name) and a `$clog2` / `$bits` size expression.
localparam int UN = 3;
module sx02_unit_var (input logic clk, output logic [7:0] o);
  logic [7:0] u1 [UN];
  logic [7:0] u2 [$clog2(16)];
  logic [7:0] u3 [$bits(logic [2:0])];
  always_ff @(posedge clk) begin u1[0] <= 1; u2[0] <= 2; u3[0] <= 3; end
  assign o = u1[0] ^ u2[0] ^ u3[0];
endmodule
