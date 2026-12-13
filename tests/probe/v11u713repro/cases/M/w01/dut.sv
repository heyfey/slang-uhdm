typedef logic [7:0] byte_t;
typedef byte_t [3:0] word_t;
typedef logic [3:0] nib_t;
typedef nib_t [1:0] pair_t;
module zzz (input logic [31:0] r, output logic [31:0] o);
  word_t keep [3];
  assign keep[0] = r;
  assign keep[1] = ~r;
  assign keep[2] = r;
  assign o = keep[0] ^ keep[1] ^ keep[2];
endmodule
module aaa (input logic [7:0] r, output logic [7:0] o);
  pair_t first;
  pair_t mem [2];
  assign first = r;
  assign mem[0] = first;
  assign mem[1] = ~first;
  assign o = mem[0] & mem[1];
endmodule
module mmm (input logic [31:0] r, output logic [31:0] o, output logic [7:0] p);
  word_t w;
  assign w = r;
  zzz uz (.r(w), .o(o));
  aaa ua (.r(r[7:0]), .o(p));
endmodule
module top (input logic [31:0] r, output logic [31:0] o0, o1, output logic [7:0] p0, p1, q);
  mmm m0 (.r(r), .o(o0), .p(p0));
  pair_t late [2];
  word_t tail [2];
  mmm m1 (.r(~r), .o(o1), .p(p1));
  assign late[0] = r[7:0];
  assign late[1] = r[15:8];
  assign tail[0] = r;
  assign tail[1] = r;
  assign q = late[0] ^ late[1] ^ tail[0][0] ^ tail[1][3];
endmodule
