typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
program zprog;
  sh_t pq [2];
endprogram
module top (input logic [7:0] r, output logic [7:0] o);
  zprog p ();
  sh_t tm [2];
  assign tm[0] = r;
  assign tm[1] = r;
  assign o = tm[0] ^ tm[1];
endmodule
