// r11u495 grid SV, cell sv03: the generate-scope axis — `[N]` declared in a
// generate-for body and in an if-generate arm, sized by a module parameter
// and by the genvar-free localparam of the scope (§ sizeFormFoldedDim495).
module sv03_gen_scope #(parameter int N = 3) (input logic clk, output logic [7:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam int K = N + 1;
    logic [7:0] m [N];
    logic [7:0] k [K];
    always_ff @(posedge clk) begin m[0] <= 8'(i); k[0] <= 8'(i + 1); end
    assign o[i] = m[0] ^ k[0];
  end
  if (N > 1) begin : gi
    logic [7:0] q [N];
    always_ff @(posedge clk) q[0] <= 8'd7;
  end
endmodule
// Grid README and residue cells: tools/probe/r11u495repro/ (README.md, cases/).
