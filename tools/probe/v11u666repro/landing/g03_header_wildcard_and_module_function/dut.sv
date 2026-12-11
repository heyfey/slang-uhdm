package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  function automatic s_t f(input logic [3:0] p, input logic [3:0] q);
    s_t r;
    r.a = p;
    r.b = q;
    return r;
  endfunction
  parameter logic [7:0] PP = 8'hA5;
  function automatic logic g(input logic v);
    return ~v;
  endfunction
endpackage
module ch(input logic d, output logic q);
  assign q = d;
endmodule
module top import pk::*; (input logic [2:0] a, output logic [2:0] o);
  function automatic logic mf(input logic v);
    return v;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : l
    ch c (.d(g(a[i])), .q(o[i]));
  end
  if (1) begin : y
    ch c (.d(mf(a[2])), .q(o[2]));
  end
endmodule
