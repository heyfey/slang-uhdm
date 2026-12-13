typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
module leaf (input logic [7:0] r, output logic [7:0] o);
  sh_t m [2];
  assign m[0] = r;
  assign m[1] = ~r;
  assign o = m[0] ^ m[1];
endmodule
module mid (input logic [7:0] r, output logic [7:0] o);
  leaf l (.r(r), .o(o));
endmodule
module top (input logic [7:0] r, output logic [7:0] o);
  mid u (.r(r), .o(o));
endmodule
