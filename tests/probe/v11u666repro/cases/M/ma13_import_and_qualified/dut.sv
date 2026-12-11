package sp;
  typedef struct packed { logic [2:0] a; logic [2:0] b; } t_t;
  function automatic t_t f(logic [2:0] p, logic [2:0] q);
    t_t r;
    r.a = p;
    r.b = q;
    return r;
  endfunction
endpackage
module dut(input logic [2:0] x, y, output logic [5:0] o, o2);
  import sp::*;
  assign o = f(x, y);
  assign o2 = sp::f(y, 3'd2);
endmodule
