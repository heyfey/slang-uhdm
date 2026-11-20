module a23_sub #(parameter int P = 4) ();
  logic [P-1:0][1:0] a [P];
  logic [P-1:0] b [P][P];
  bit   [3:0] c [P];
  int         d [P];
  byte        e [P];
  integer     f [P];
  reg   [3:0] g [P];
endmodule
module a23_packed_unpacked ();
  a23_sub u0 ();
endmodule
