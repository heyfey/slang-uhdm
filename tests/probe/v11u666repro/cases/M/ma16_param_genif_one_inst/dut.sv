package sp;
  typedef struct packed { logic [2:0] a; logic [2:0] b; } t_t;
endpackage
module leaf #(parameter int N = 0)(input logic [2:0] x, y, output logic [5:0] o);
  import sp::*;
  function automatic t_t f(logic [2:0] p, logic [2:0] q);
    t_t r;
    r.a = p;
    r.b = q;
    return r;
  endfunction
  if (N == 1) begin : h
    assign o = f(x, y);
  end else begin : k
    assign o = '0;
  end
endmodule
module dut(input logic [2:0] x, y, output logic [5:0] o, o2);
  leaf #(.N(1)) l0 (.x(x), .y(y), .o(o));
  leaf #(.N(0)) l1 (.x(y), .y(x), .o(o2));
endmodule
