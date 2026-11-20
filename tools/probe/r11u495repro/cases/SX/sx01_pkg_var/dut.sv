// r11u495 grid SX, cell sx01: PACKAGE-scope unpacked variables / nets sized
// by a package parameter (the § 80 hoist site) read by an importing module.
package sx01_pk;
  parameter int PN = 3;
  localparam int LN = 2;
  logic [7:0] v_par [PN];
  logic [7:0] v_loc [LN];
  logic [7:0] v_lit [4];
  logic [7:0] v_mix [PN][0:1];
  wire  [7:0] n_par [PN];
endpackage
module sx01_pkg_var import sx01_pk::*; (input logic clk, output logic [7:0] o);
  always_ff @(posedge clk) v_par[0] <= 8'd1;
  assign o = v_par[0] ^ v_loc[0] ^ v_lit[0] ^ v_mix[0][0] ^ n_par[0];
endmodule
