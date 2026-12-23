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
module y01 #(parameter int K = 1) (input logic [15:0] v, input logic [23:0] d, output logic [23:0] o4);
  assign o4 = p1::fpk(v, p1::pk_t'(d));
endmodule
module top(input logic [15:0] v, input logic [23:0] d, output logic [23:0] a4, b4);
  y01 #(.K(0)) u0(v, d, a4);
  y01 u1(v, d, b4);
endmodule
