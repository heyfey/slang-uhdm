// r11u495 grid SV, cell sv04: the PRODUCT axis — mixed size-form and
// range-form dims, two named dims, a named dim next to a literal one.
module sv04_sub #(parameter int A = 2, parameter int B = 3) (input logic clk, output logic [7:0] o);
  logic [7:0] x1 [A][4];
  logic [7:0] x2 [4][A];
  logic [7:0] x3 [A][B];
  logic [7:0] x4 [0:A-1][B];
  logic [7:0] x5 [A][0:1][B];
  always_ff @(posedge clk) begin
    x1[0][0] <= 1; x2[0][0] <= 2; x3[0][0] <= 3; x4[0][0] <= 4; x5[0][0][0] <= 5;
  end
  assign o = x1[0][0] ^ x2[0][0] ^ x3[0][0] ^ x4[0][0] ^ x5[0][0][0];
endmodule
module sv04_multidim (input logic clk, output logic [7:0] o);
  sv04_sub #(.A(2), .B(5)) u (.clk(clk), .o(o));
endmodule
// Grid README and residue cells: tools/probe/r11u495repro/ (README.md, cases/).
