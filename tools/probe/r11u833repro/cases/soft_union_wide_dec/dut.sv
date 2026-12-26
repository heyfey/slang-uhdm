// § std2023Default833 abstention: a 1800-2023 construct beside an unsized decimal literal wider than 32 bits.
// The law reads the file at 1800-2023, where slang keeps the literal's width; golden keeps the 1800-2017 value
// (compare wide_dec_2017, read at 1800-2017): the literal's objects are further from golden than 1800-2017's.
module top(input logic [7:0] a, output logic [63:0] o);
  typedef union soft { logic [7:0] w; logic [3:0] n; } u_t;
  localparam P = 12345678901;
  u_t u;
  assign u.w = a;
  assign o = P;
endmodule
