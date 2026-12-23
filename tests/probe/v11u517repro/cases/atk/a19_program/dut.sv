module top (output logic [7:0] o);
  assign o = 0;
endmodule
program pr #(parameter int N = 2);
  typedef struct packed { logic a; } e_t;
  typedef e_t [N-1:0] d_t;
  d_t x;
endprogram
