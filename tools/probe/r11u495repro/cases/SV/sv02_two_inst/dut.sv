// r11u495 grid SV, cell sv02: the parameter OVERRIDE axis — the same body
// elaborated with the default, a positional and a named override; each
// instance must carry ITS folded size (§ sizeFormFoldedDim495).
module sv02_sub #(parameter int P = 3, parameter int Q = 2) (input logic clk, output logic [7:0] o);
  logic [7:0] a [P];
  logic [7:0] b [P][Q];
  always_ff @(posedge clk) begin a[0] <= 8'd1; b[0][0] <= 8'd2; end
  assign o = a[0] ^ b[0][0];
endmodule
module sv02_two_inst (input logic clk, output logic [7:0] o1, o2, o3);
  sv02_sub u_d (.clk(clk), .o(o1));
  sv02_sub #(4) u_p (.clk(clk), .o(o2));
  sv02_sub #(.P(6), .Q(3)) u_n (.clk(clk), .o(o3));
endmodule
