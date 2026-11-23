package p;
  parameter int N = 3;
  typedef struct packed { logic a; } e_t;
  typedef e_t [N-1:0] d_t;
endpackage
module top (output logic [7:0] o);
  p::d_t x;
  assign x = '1;
  assign o = 8'(x);
endmodule
