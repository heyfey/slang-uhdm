module m #(parameter int N = 2) (output logic [7:0] o);
  typedef struct packed { logic a; } e_t;
  typedef e_t [N-1:0] d_t [2];
  d_t x;
  assign x[0] = '1;
  assign x[1] = '0;
  assign o = 8'(x[0]);
endmodule
module top (output logic [7:0] o);
  m #(.N(3)) u (.o(o));
endmodule
