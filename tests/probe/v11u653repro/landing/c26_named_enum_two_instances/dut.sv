module sub(output logic [7:0] o);
  typedef enum logic [1:0] {A = 2'd1, B = 2'd2} e_t;
  logic [7:0] x;
  assign x[1:0] = A;
  assign o = x;
endmodule
module top(output logic [7:0] o, p);
  sub u1(.o(o));
  sub u2(.o(p));
endmodule
