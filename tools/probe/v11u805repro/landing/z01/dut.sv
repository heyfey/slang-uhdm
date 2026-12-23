package p1;
  typedef struct packed { logic [7:0] a; logic [15:0] b; } pk_t;
  function automatic pk_t fpk(input logic [15:0] v, input pk_t r);
    pk_t ret;
    ret = r;
    ret.a[3] = v[0];
    ret.b[11:4] = v[7:0];
    return ret;
  endfunction
endpackage
module y01 #(parameter int K = 1) (input logic [15:0] v, input logic [23:0] d,
                                   output logic [23:0] o1, o2, o4, output logic [27:0] o3);
  typedef struct packed { logic [7:0] a; logic [15:0] b; } s_t;
  typedef struct packed { s_t in; logic [3:0] c; } o_t;
  function automatic s_t f1(input logic [15:0] x, input s_t r);
    s_t ret;
    ret = r;
    ret.a[3] = x[0];
    ret.b[K*8 +: 8] = x[7:0];
    ret.a[1:0] = x[2:1];
    return ret;
  endfunction
  function automatic o_t f2(input logic [15:0] x, input o_t r);
    f2 = r;
    f2.in.a[2] = x[1];
    f2.c[3 -: 2] = x[5:4];
  endfunction
  task automatic t1(input logic [15:0] x, input s_t r, output s_t q);
    q = r;
    q.b[7:0] = x[15:8];
  endtask
  s_t w;
  always_comb t1(v, s_t'(d), w);
  assign o1 = f1(v, s_t'(d));
  assign o2 = w;
  assign o3 = f2(v, o_t'({d, 4'h0}));
  assign o4 = p1::fpk(v, p1::pk_t'(d));
endmodule
module top(input logic [15:0] v, input logic [23:0] d,
           output logic [23:0] a1, a2, a4, b1, b2, b4, output logic [27:0] a3, b3);
  y01 #(.K(0)) u0(v, d, a1, a2, a4, a3);
  y01 u1(v, d, b1, b2, b4, b3);
endmodule
