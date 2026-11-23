module top #(parameter int N = 3) (output logic [7:0] o);
  typedef struct packed { logic a; logic b; } e_t;
  typedef e_t [N-1:0] d_t;
  d_t x;
  assign x = '1;
  assign o = 8'(x);
endmodule
