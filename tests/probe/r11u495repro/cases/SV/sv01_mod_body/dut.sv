// r11u495 grid SV (array_var), cell sv01: module-body unpacked VARIABLES over
// every size-form spelling.  § sizeFormFoldedDim495: a named `[N]` sized by
// compileExpression's folded constant (Surelog v1.88 c99b16d9bd).
// Rows: literal [4] / literal arithmetic [2*2] / parameter [P] / localparam
// [L] / parameter arithmetic [P*2] / range [0:P-1] (control, always folds).
module sv01_sub #(parameter int P = 3) (input logic clk, output logic [7:0] o);
  localparam int L = 5;
  logic [7:0] v_lit [4];
  logic [7:0] v_ari [2*2];
  logic [7:0] v_par [P];
  logic [7:0] v_loc [L];
  logic [7:0] v_mul [P*2];
  logic [7:0] v_rng [0:P-1];
  always_ff @(posedge clk) begin
    v_lit[0] <= 8'd1; v_ari[0] <= 8'd2; v_par[0] <= 8'd3;
    v_loc[0] <= 8'd4; v_mul[0] <= 8'd5; v_rng[0] <= 8'd6;
  end
  assign o = v_lit[0] ^ v_ari[0] ^ v_par[0] ^ v_loc[0] ^ v_mul[0] ^ v_rng[0];
endmodule
module sv01_mod_body (input logic clk, output logic [7:0] o);
  sv01_sub u (.clk(clk), .o(o));
endmodule
// Grid README and residue cells: tools/probe/r11u495repro/ (README.md, cases/).
