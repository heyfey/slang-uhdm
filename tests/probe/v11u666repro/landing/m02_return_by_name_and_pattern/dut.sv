module top(input logic [3:0] x, input logic [3:0] y, output logic [7:0] o, output logic [7:0] o2);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  function automatic s_t f(input logic [3:0] p, input logic [3:0] q);
    f.a = p;
    f.b = q;
  endfunction
  function automatic s_t g(input logic [3:0] p, input logic [3:0] q);
    return '{a: p, b: q};
  endfunction
  assign o = f(x, y);
  assign o2 = g(x, y);
endmodule
