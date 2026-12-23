module m #(parameter int N = 2) (output logic [7:0] o);
  typedef struct packed { logic [1:0] a; } e_t;
  typedef e_t [N-1:0] d_t;
  typedef struct packed { d_t f; logic z; } s_t;
  s_t x;
  assign x = '1;
  assign o = 8'(x);
endmodule
module top (output logic [7:0] o);
  m #(.N(3)) u (.o(o));
endmodule
