package sp;
  typedef struct packed { logic [2:0] a; logic [2:0] b; } t_t;
endpackage
module dut(input logic [3:0] x, input logic [2:0] y, output logic [5:0] o, o2);
  import sp::*;
  function automatic t_t f(logic [2:0] p, logic [2:0] q);
    t_t r;
    r.a = p;
    r.b = q;
    return r;
  endfunction
  assign o = f(3'(x), y);
  assign o2 = f($unsigned(y), y);
endmodule
