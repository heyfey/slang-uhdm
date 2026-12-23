module top(input logic [3:0] x, input logic [3:0] y, output logic [11:0] o, output logic [3:0] p);
  typedef struct packed { logic [3:0] a; logic [3:0] b; logic [3:0] c; } s_t;
  function automatic s_t f(input logic [3:0] u, input logic [3:0] v);
    s_t r;
    r = '0;
    r.a = u;
    r.c = u ^ v;
    return r;
  endfunction
  s_t w;
  assign w = f(x, y);
  assign o = w;
  assign p = w.c;
endmodule
