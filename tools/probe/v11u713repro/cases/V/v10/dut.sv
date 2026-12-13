typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
module top (input logic [7:0] r, output logic [7:0] o);
  sh_t [1:0] pk2;
  sh_t s;
  assign pk2 = {r, r};
  assign s = pk2[1];
  assign o = s;
endmodule
