module y01 #(parameter int K = 1) (input logic [15:0] v, input logic [23:0] d, output logic [23:0] o1);
  typedef struct packed { logic [7:0] a; logic [15:0] b; } s_t;
  function automatic s_t f1(input logic [15:0] x, input s_t r);
    s_t ret;
    ret = r;
    ret.a[3] = x[0];
    ret.b[K*8 +: 8] = x[7:0];
    ret.a[1:0] = x[2:1];
    return ret;
  endfunction
  typedef struct packed { s_t in; logic [3:0] c; } o_t;
  function automatic o_t f2(input logic [15:0] x, input o_t r);
    f2 = r;
    f2.c[3 -: 2] = x[5:4];
  endfunction
  logic [27:0] o3;
  assign o3 = f2(v, o_t'({d, 4'h0}));
  assign o1 = f1(v, s_t'(d));
endmodule
module top(input logic [15:0] v, input logic [23:0] d, output logic [23:0] a1, b1);
  y01 #(.K(0)) u0(v, d, a1);
  y01 u1(v, d, b1);
endmodule
