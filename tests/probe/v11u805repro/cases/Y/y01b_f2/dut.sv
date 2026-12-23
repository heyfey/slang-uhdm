module y01 #(parameter int K = 1) (input logic [15:0] v, input logic [23:0] d, output logic [27:0] o3);
  typedef struct packed { logic [7:0] a; logic [15:0] b; } s_t;
  typedef struct packed { s_t in; logic [3:0] c; } o_t;
  function automatic o_t f2(input logic [15:0] x, input o_t r);
    f2 = r;
    f2.in.a[2] = x[1];
    f2.c[3 -: 2] = x[5:4];
  endfunction
  assign o3 = f2(v, o_t'({d, 4'h0}));
endmodule
module top(input logic [15:0] v, input logic [23:0] d, output logic [27:0] a3, b3);
  y01 #(.K(0)) u0(v, d, a3);
  y01 u1(v, d, b3);
endmodule
