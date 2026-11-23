module m #(parameter int N = 2) (output logic [7:0] o);
  typedef struct packed { logic a; } e_t;
  typedef e_t [N-1:0] d_t;
  function automatic d_t f(input d_t v); return ~v; endfunction
  d_t x;
  assign x = f('0);
  assign o = 8'(x);
endmodule
module top (output logic [7:0] o);
  m #(.N(3)) u (.o(o));
endmodule
