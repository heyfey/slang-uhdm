package pr; localparam int W = 6; endpackage
module top (output logic z);
  import pr::W;
  logic [W-1:0] v;
  assign v = '1;
  always_comb begin z = 0; foreach (v[k]) z ^= v[k]; end
endmodule
