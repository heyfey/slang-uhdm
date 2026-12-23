package sp;
  typedef struct packed { logic [2:0] a; logic [2:0] b; } t_t;
endpackage
module leaf(input logic [2:0] x, y, output logic [5:0] o);
  import sp::*;
  function automatic t_t f(logic [2:0] p, logic [2:0] q);
    t_t r;
    r.a = p;
    r.b = q;
    return r;
  endfunction
  assign o = f(x, y);
endmodule
module mid(input logic [2:0] x, y, output logic [5:0] o);
  leaf l (.x(y), .y(x), .o(o));
endmodule
module dut(input logic [2:0] x, y, output logic [5:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    mid m (.x(x), .y(y), .o(o[i]));
  end
endmodule
