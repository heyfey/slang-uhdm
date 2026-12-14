package pa;
  parameter int unsigned W = 4*8;
  parameter logic [15:0] LO = 16'h1234;
  parameter logic [7:0] HI = 8'hab;
  typedef enum logic [1:0] { M0 = 2'd0, M1 = 2'd1 } mode_e;
  typedef struct packed { logic en; mode_e mode; } sub_t;
  typedef struct packed { logic m; logic [W-1:0] pre; sub_t sub; } cfg_t;
  parameter cfg_t C1 = '{m: 1'b0, pre: W'({HI, LO}), sub: '{en: 1'b1, mode: M1}};
  parameter cfg_t C2 = '{m: 1'b1, pre: W'(LO), sub: '{en: 1'b0, mode: M0}};
  parameter cfg_t C3 = '{m: 1'b1, pre: {8'h0, HI, LO}, sub: '{en: 1'b0, mode: M0}};
endpackage
package pw;
  parameter int unsigned WW = 32*4;
  typedef struct packed { logic wm; logic [WW-1:0] wpre; pa::sub_t wsub; } wcfg_t;
  parameter wcfg_t WC = '{wm: 1'b0, wpre: WW'({pa::HI, pa::LO}), wsub: '{en: 1'b1, mode: pa::M1}};
endpackage
module one #(parameter int N = 1, parameter pa::cfg_t Cfg [N] = '{pa::C1}) (output logic [35:0] o);
  assign o = Cfg[0];
endmodule
module two #(parameter int N = 2, parameter pa::cfg_t Cfg [N] = '{pa::C1, pa::C2}) (output logic [35:0] o [2]);
  assign o[0] = Cfg[0];
  assign o[1] = Cfg[1];
endmodule
module same #(parameter pa::cfg_t Cfg [2] = '{pa::C1, pa::C1}) (output logic [35:0] o);
  assign o = Cfg[1];
endmodule
module mixed #(parameter pa::cfg_t Cfg [2] = '{pa::C3, '{m: 1'b0, pre: 32'h5, sub: '{en: 1'b0, mode: pa::M1}}})
  (output logic [35:0] o);
  assign o = Cfg[0] ^ Cfg[1];
endmodule
module wide #(parameter pw::wcfg_t Cfg [1] = '{pw::WC}) (output logic [131:0] o);
  assign o = Cfg[0];
endmodule
module imp import pa::*; #(parameter cfg_t Cfg [1] = '{C1}) (output logic [35:0] o);
  assign o = Cfg[0];
endmodule
module loc (output logic [35:0] o);
  localparam pa::cfg_t Cfg [1] = '{pa::C1};
  assign o = Cfg[0];
endmodule
module scal #(parameter pa::cfg_t Cfg = pa::C1) (output logic [35:0] o);
  assign o = Cfg;
endmodule
module dut (output logic [35:0] o [10], output logic [131:0] w);
  one u0 (.o(o[0]));
  two u1 (.o(o[1:2]));
  same u2 (.o(o[3]));
  one #(.Cfg('{pa::C2})) u3 (.o(o[4]));
  mixed u4 (.o(o[5]));
  wide u5 (.o(w));
  imp u6 (.o(o[6]));
  loc u7 (.o(o[7]));
  scal u8 (.o(o[8]));
  one u9 (.o(o[9]));
endmodule
