interface types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endinterface
interface fi (types t);
  typedef t.s_t r_t;
  logic [15:0] q;
  task automatic tk(input r_t [1:0] v, output logic [15:0] o); o = v; endtask
  always_comb tk(16'h1234, q);
endinterface
module top; types t(); fi u(t); endmodule
