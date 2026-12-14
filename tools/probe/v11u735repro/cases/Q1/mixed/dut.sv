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
module mixed #(parameter pa::cfg_t Cfg [2] = '{pa::C3, '{m: 1'b0, pre: 32'h5, sub: '{en: 1'b0, mode: pa::M1}}})
  (output logic [35:0] o);
  assign o = Cfg[0] ^ Cfg[1];
endmodule
module dut (output logic [35:0] o);
  mixed u4 (.o(o));
endmodule
