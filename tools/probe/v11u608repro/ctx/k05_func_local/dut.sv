interface types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endinterface
interface fi (types t);
  typedef t.s_t r_t;
  logic [15:0] q;
  function automatic logic [15:0] g(logic [15:0] v); r_t [1:0] l; l = v; return l; endfunction
  assign q = g(16'h1234);
endinterface
module top; types t(); fi u(t); endmodule
