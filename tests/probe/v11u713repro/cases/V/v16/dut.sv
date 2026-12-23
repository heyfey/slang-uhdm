typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
module zbus;
  sh_t q [2];
endmodule
module top (input logic [7:0] r, output logic [7:0] o);
  zbus b ();
  sh_t tm [2];
  assign tm[0] = r;
  assign tm[1] = r;
  assign o = tm[0] ^ tm[1];
endmodule
