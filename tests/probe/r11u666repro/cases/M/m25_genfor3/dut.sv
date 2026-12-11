package sp;
  typedef struct packed { logic [2:0] a; logic [2:0] b; } t_t;
endpackage
module dut(input logic [2:0] x, y, output logic [5:0] o [3]);
  import sp::*;
  function automatic t_t f(logic [2:0] p, logic [2:0] q);
    t_t r;
    r.a = p;
    r.b = q;
    return r;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    t_t w;
    assign w = f(x, y);
    assign o[i] = w;
  end
endmodule
