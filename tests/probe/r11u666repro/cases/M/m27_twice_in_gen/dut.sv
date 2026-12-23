package sp;
  typedef struct packed { logic [2:0] a; logic [2:0] b; } t_t;
endpackage
module sub(input logic [2:0] x, y, output logic [5:0] o);
  import sp::*;
  function automatic t_t f(logic [2:0] p, logic [2:0] q);
    t_t r;
    r.a = p;
    r.b = q;
    return r;
  endfunction
  t_t w;
  assign w = f(x, y);
  assign o = w;
endmodule
module dut(input logic [2:0] x, y, output logic [5:0] o, o2);
  sub u1(.x(x), .y(y), .o(o));
  if (1) begin : g
    sub u2(.x(y), .y(x), .o(o2));
  end
endmodule
