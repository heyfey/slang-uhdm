package sp;
  typedef struct packed { logic [2:0] a; logic [2:0] b; } t_t;
  function automatic t_t f(t_t z, logic [2:0] q, logic [1:0] k);
    t_t r;
    r.a[1:0] = q[1:0];
    return r;
  endfunction
endpackage
module dut(input logic [2:0] x, y, output logic [5:0] o);
  import sp::*;
  t_t w, z0;
  assign z0 = {x, y};
  assign w = f(z0, y, x[1:0]);
  assign o = w;
endmodule
