typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
module aa (input logic [7:0] r, output logic [7:0] o);
  sh_t am [2];
  assign am[0] = r;
  assign am[1] = r;
  assign o = am[0] ^ am[1];
endmodule
module zz (input sh_t pin [2], output logic [7:0] o);
  assign o = pin[0] ^ pin[1];
endmodule
module top (input logic [7:0] r, output logic [7:0] o0, o1);
  sh_t tw [2];
  assign tw[0] = r;
  assign tw[1] = r;
  aa ua (.r(r), .o(o0));
  zz uz (.pin(tw), .o(o1));
endmodule
