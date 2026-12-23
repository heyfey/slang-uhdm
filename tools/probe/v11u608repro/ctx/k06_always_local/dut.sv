interface types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endinterface
interface fi (types t);
  typedef t.s_t r_t;
  logic [15:0] q;
  always_comb begin r_t [1:0] l; l = 16'h1234; q = l; end
endinterface
module top; types t(); fi u(t); endmodule
