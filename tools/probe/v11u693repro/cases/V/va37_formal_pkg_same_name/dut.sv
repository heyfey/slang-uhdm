package pq;
  typedef enum logic [1:0] { PA, PB } st_t;
endpackage
module m1(input logic [1:0] in, output logic [1:0] out);
  typedef enum logic [1:0] { IDLE, RUN, DONE } st_t;
  st_t cur;
  function automatic logic [1:0] f(input st_t s);
    return s;
  endfunction
  assign cur = st_t'(in);
  assign out = f(cur);
endmodule
module top(input logic [1:0] a, output logic [1:0] x, x2);
  m1 u0 (a, x);
  m1 u2 (~a, x2);
endmodule
