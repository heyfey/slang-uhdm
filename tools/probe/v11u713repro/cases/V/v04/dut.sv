typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
module top (input logic [7:0] r, output logic [7:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    sh_t gm [2];
    assign gm[0] = r;
    assign gm[1] = r;
  end
  assign o = g[0].gm[0] ^ g[1].gm[1];
endmodule
