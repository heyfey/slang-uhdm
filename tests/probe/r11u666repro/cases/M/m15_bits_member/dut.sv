package sp;
  typedef struct packed { logic a; logic [6:0] b; } t_t;
endpackage
module dut(input logic [2:0] x, y, output logic [7:0] o);
  import sp::*;
  function automatic t_t f(logic [2:0] p, logic [2:0] q);
    t_t r;
    r.a = (p == 3'd1) | (q == 3'd2);
    r.b = {4'b0, q};
    return r;
  endfunction
  t_t w;
  assign w = f(x, y);
  assign o = w;
endmodule
