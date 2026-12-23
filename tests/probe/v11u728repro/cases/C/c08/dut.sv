package p;
  typedef struct packed { logic [31:0] a; logic [15:0] b; int unsigned n; } s_t;
  localparam s_t C = '{a: 32'h12345678, b: 16'h00A5, n: 8};
  localparam s_t E = '{a: 32'h00000011, b: 16'h000F, n: 2};
  function automatic s_t f(s_t c);
    f = c;
    f.b = c.b | 16'h1000;
  endfunction
  function automatic s_t g(s_t x, s_t y);
    g = x;
    g.a = y.a;
  endfunction
  localparam s_t D = f(C);
endpackage
module d1 #(parameter p::s_t P = p::D) (output logic [15:0] o);
  assign o = P.b;
endmodule
module d2 #(parameter p::s_t Q = p::D) (output logic [15:0] o);
  assign o = Q.b;
endmodule
module top (output logic [15:0] o [2]);
  d1 a (.o(o[0]));
  d2 b (.o(o[1]));
endmodule
