package cr;
  typedef struct packed { int unsigned XLEN; logic FLAG; } cfg_t;
  localparam cfg_t D = '{XLEN: 32'd64, FLAG: 1'b1};
endpackage
module child #(parameter type it_t = logic, parameter it_t INT = '0) (input logic sel, output logic [63:0] o);
  assign o = sel ? INT.S_SW : INT.M_SW;
endmodule
module pa import cr::*; #(parameter cfg_t Cfg = D) (input logic sel, output logic [63:0] o);
  localparam type it_t = struct packed { logic [Cfg.XLEN-1:0] S_SW; logic [Cfg.XLEN-1:0] M_SW; };
  localparam it_t INT = '{S_SW: Cfg.XLEN'(1), M_SW: Cfg.XLEN'(3)};
  localparam it_t OTHER = '{S_SW: Cfg.XLEN'(5), M_SW: Cfg.XLEN'(7)};
  child #(.it_t(it_t), .INT(INT)) dut (.sel(sel), .o(o));
endmodule
module pb (input logic sel, output logic [63:0] o);
  localparam type it_t = struct packed { logic [31:0] M_SW; logic [31:0] S_SW; };
  localparam it_t INT = '{S_SW: 32'd9, M_SW: 32'd8};
  child #(.it_t(it_t), .INT(INT)) dut (.sel(sel), .o(o));
endmodule
module top (input logic sel, output logic [63:0] o, o2);
  pa a (.sel(sel), .o(o));
  pb b (.sel(sel), .o(o2));
endmodule
