package p;
  typedef struct packed { int unsigned DLY; int unsigned W; } hsk_t;
  typedef struct packed { hsk_t HSK; } cfg_t;
endpackage
interface bus_if import p::*; #(parameter cfg_t CFG = '{HSK: '{DLY: 1, W: 2}}) (input logic clk);
  logic [7:0] req;
  logic [7:0] req_dly [0:CFG.HSK.DLY];
  logic [7:0] req_w [0:CFG.HSK.W];
  typedef struct packed { logic [7:0] dat; } req_t;
  req_t req_s_dly [0:CFG.HSK.DLY];
  req_t req_s_w [0:CFG.HSK.W];
  assign req_s_dly[0] = '{dat: req};
  assign req_s_w[0] = '{dat: ~req};
  assign req_dly[0] = req;
  assign req_w[0] = req;
  modport man (output req, input req_dly, input req_s_dly, input req_w, input req_s_w);
  modport sub (input req, input req_dly, input req_s_dly, input req_w, input req_s_w);
endinterface
module reg_req (bus_if.sub sub, bus_if.man man, output logic [7:0] o);
  assign man.req = sub.req;
  assign o = man.req_dly[0] + sub.req_s_dly[0].dat + man.req_s_w[0].dat + sub.req_w[0];
endmodule
module tap (bus_if.sub sub, output logic [7:0] o);
  assign o = sub.req_s_w[0].dat ^ sub.req_dly[0];
endmodule
module dut import p::*; #(parameter cfg_t CP = '{HSK: '{DLY: 2, W: 3}})
  (input logic clk, input logic [7:0] a, output logic [7:0] o [5]);
  localparam cfg_t C1 = '{HSK: '{DLY: 1, W: 1}};
  localparam cfg_t C0 = '{HSK: '{DLY: 0, W: 4}};
  bus_if #(.CFG(C1)) bs (.clk(clk));
  bus_if #(.CFG(C0)) bm (.clk(clk));
  bus_if #(.CFG(CP)) bp (.clk(clk));
  bus_if #(.CFG('{HSK: '{DLY: 3, W: 0}})) bl (.clk(clk));
  bus_if bd (.clk(clk));
  assign bs.req = a;
  assign bp.req = ~a;
  assign bd.req = a + 8'd1;
  reg_req u0 (.sub(bs), .man(bm), .o(o[0]));
  reg_req u1 (.sub(bp), .man(bl), .o(o[1]));
  tap t0 (.sub(bs), .o(o[2]));
  tap t1 (.sub(bd), .o(o[3]));
  tap t2 (.sub(bl), .o(o[4]));
endmodule
module top (input logic clk, input logic [7:0] a, output logic [7:0] o0 [5], output logic [7:0] o1 [5]);
  dut d0 (.clk(clk), .a(a), .o(o0));
  dut #(.CP('{HSK: '{DLY: 4, W: 1}})) d1 (.clk(clk), .a(a), .o(o1));
endmodule
