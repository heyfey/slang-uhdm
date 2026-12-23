interface arr_if #(parameter int unsigned N = 2) (input logic clk);
  typedef struct packed { logic [7:0] dat; } req_t;
  req_t one;
  req_t ra [0:N], rb [3];
  typedef struct packed { logic [3:0] id; logic v; } rsp_t;
  logic [7:0] plain [0:N];
  rsp_t sa [2][0:N];
  typedef union packed { logic [7:0] w; logic [1:0][3:0] n; } u_t;
  u_t ua [0:1];
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  e_t ea [0:N];
  typedef struct packed { logic q; } last_t;
  last_t la [4];
  assign ra[0] = '{dat: plain[0]};
  assign sa[0][0] = '{id: 4'd1, v: one.dat[0]};
  modport m (input ra, rb, sa, ua, ea, la, output one, plain);
endinterface
package pk;
  typedef struct packed { logic [7:0] dat; } preq_t;
endpackage
module ctl (input logic [7:0] i, output logic [7:0] o);
  typedef struct packed { logic [7:0] dat; } mreq_t;
  mreq_t ma [0:1];
  pk::preq_t pa [0:1];
  assign ma[0] = '{dat: i};
  assign pa[0] = '{dat: ma[0].dat};
  assign o = pa[0].dat;
endmodule
module use_m (arr_if.m p, input logic [7:0] i, output logic [7:0] o);
  assign p.one = '{dat: i};
  assign p.plain[0] = i;
  assign o = p.ra[0].dat + {3'b0, p.sa[0][0].id, p.sa[0][0].v};
endmodule
module top (input logic clk, input logic [7:0] i, output logic [7:0] o0, o1, o2);
  arr_if a0 (.clk(clk));
  arr_if #(.N(4)) a1 (.clk(clk));
  use_m u0 (.p(a0), .i(i), .o(o0));
  use_m u1 (.p(a1), .i(~i), .o(o1));
  ctl c (.i(i), .o(o2));
endmodule
