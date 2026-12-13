typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
interface abus;
  sh_t q [2][3];
endinterface
module top (input logic [7:0] r, output logic [7:0] o);
  abus b ();
  assign b.q[0][1] = r;
  assign o = b.q[0][1];
endmodule
