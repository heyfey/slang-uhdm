typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
module top (input logic [7:0] r, output logic [7:0] o);
  logic [3:0] pre;
  var sh_t vs [2];
  assign pre = r[3:0];
  assign vs[0] = r;
  assign vs[1] = r;
  assign o = vs[0] ^ vs[1] ^ pre;
endmodule
