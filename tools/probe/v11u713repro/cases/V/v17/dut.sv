typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
interface abus;
  sh_t q [2];
  sh_t s;
endinterface
module leaf (input logic [7:0] r, output logic [7:0] o);
  sh_t lm [2];
  assign lm[0] = r;
  assign lm[1] = r;
  assign o = lm[0] ^ lm[1];
endmodule
module top (input logic [7:0] r, output logic [7:0] o);
  abus b ();
  leaf l (.r(r), .o(o));
endmodule
