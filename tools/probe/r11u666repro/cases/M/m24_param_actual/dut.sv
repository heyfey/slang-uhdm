package sp;
  typedef struct packed { logic [2:0] a; logic [2:0] b; } t_t;
endpackage
module dut #(parameter logic [2:0] K = 3'd5) (input logic [2:0] x, y, output logic [5:0] o);
  import sp::*;
  function automatic t_t f(logic [2:0] p, logic [2:0] q);
    t_t r;
    r.a = p;
    r.b = q;
    return r;
  endfunction
  t_t w;
  assign w = f(K, y);
  assign o = w;
endmodule
