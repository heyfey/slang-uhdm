typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
module cc (input logic [7:0] r, output logic [7:0] o);
  sh_t cm [2];
  assign cm[0] = r;
  assign cm[1] = r;
  assign o = cm[0] | cm[1];
endmodule
module aa (input logic [7:0] r, output logic [7:0] o);
  cc c (.r(r), .o(o));
endmodule
module bb (input logic [7:0] r, output logic [7:0] o);
  sh_t bm [2];
  assign bm[0] = r;
  assign bm[1] = r;
  cc c (.r(bm[0]), .o(o));
endmodule
module top (input logic [7:0] r, output logic [7:0] o0, o1);
  aa ua (.r(r), .o(o0));
  bb ub (.r(r), .o(o1));
endmodule
