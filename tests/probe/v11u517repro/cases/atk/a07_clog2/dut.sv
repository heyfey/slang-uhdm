module m #(parameter int N = 8) (output logic [7:0] o);
  typedef struct packed { logic a; } e_t;
  typedef e_t [$clog2(N)-1:0] d_t;
  d_t x;
  assign x = '1;
  assign o = 8'(x);
endmodule
module top (output logic [7:0] o);
  m #(.N(16)) u (.o(o));
endmodule
