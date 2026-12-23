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
  for (genvar i = 0; i < 2; i++) begin : g
    if (i == 1) begin : h
      assign o = f(x, y);
    end
  end
endmodule
module dut(input logic [2:0] x, y, output logic [5:0] o, o2);
  leaf l0 (.x(x), .y(y), .o(o));
  leaf l1 (.x(y), .y(x), .o(o2));
endmodule
