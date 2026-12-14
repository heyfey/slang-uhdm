package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } ps_t;
  typedef union packed { logic [7:0] w; logic [1:0][3:0] n; } pu_t;
endpackage
typedef struct { real r; bit [7:0] data; } us_t;
function automatic us_t usum(input us_t driver[]);
  usum.r = 0.0;
  usum.data = 0;
  foreach (driver[i]) usum.data |= driver[i].data;
endfunction
typedef us_t a1_t;
typedef a1_t a2_t;
typedef pk::ps_t pa_t;
typedef pk::pu_t ua_t;
nettype us_t n1_t with usum;
nettype a2_t n2_t with usum;
nettype n1_t n3_t;
module m1 (input logic [7:0] i, output logic [7:0] o);
  n1_t net1;
  n2_t net2;
  n3_t net3;
  a1_t v1;
  a2_t v2;
  pa_t p;
  ua_t u;
  assign p = '{a: i[3:0], b: i[7:4]};
  assign u.w = i;
  assign o = {p.b, p.a} ^ u.w;
endmodule
module m2 (input logic [7:0] i, output logic [7:0] o);
  a2_t w2;
  n2_t netb;
  pa_t q;
  assign q = '{a: i[7:4], b: i[3:0]};
  assign o = q;
endmodule
module top (input logic [7:0] i, output logic [7:0] o0, o1, o2);
  m1 x0 (.i(i), .o(o0));
  m1 x1 (.i(~i), .o(o1));
  m2 y0 (.i(i), .o(o2));
endmodule
