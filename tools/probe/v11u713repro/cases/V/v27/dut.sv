typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
interface abus;
  sh_t q [2];
endinterface
module leaf (input logic [7:0] r, output logic [7:0] o);
  sh_t s;
  assign s = r;
  assign o = s;
endmodule
module top (input logic [7:0] r, output logic [7:0] o);
  abus b ();
  leaf l (.r(r), .o(o));
endmodule
