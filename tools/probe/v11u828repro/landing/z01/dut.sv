package cfg_pkg;
  typedef struct {
    int unsigned DLY;
    bit          HLD;
  } hsk_t;
  typedef struct {
    int unsigned ADR;
    int unsigned DAT;
  } bus_t;
  typedef struct {
    hsk_t        HSK;
    bus_t        BUS;
    int unsigned ID;
  } cfg_t;
  localparam hsk_t HSK_DEF = '{DLY: 0, HLD: 1'b0};
  localparam bus_t BUS_DEF = '{ADR: 16, DAT: 8};
  localparam cfg_t CFG_DEF = '{HSK: HSK_DEF, BUS: BUS_DEF, ID: 3};
  localparam cfg_t CFG_ALT = '{HSK: '{DLY: 2, HLD: 1'b1}, BUS: BUS_DEF, ID: 4};
endpackage

interface bus_if
  import cfg_pkg::*;
#(
  parameter cfg_t CFG = CFG_DEF
)(
  input logic clk
);
  logic [CFG.BUS.ADR-1:0] adr;
  logic [CFG.BUS.DAT-1:0] dat;
  logic                   vld;
  modport man (output adr, output dat, output vld);
  modport sub (input  adr, input  dat, input  vld);
endinterface

module sink
  import cfg_pkg::*;
#(
  parameter cfg_t CFG = CFG_DEF
)(
  bus_if.sub s,
  output logic o
);
  assign o = s.vld & s.adr[0];
endmodule

module arb #(
  parameter int unsigned N = 2,
  parameter int unsigned PRI [N-1:0]
)(
  bus_if.sub s [N-1:0],
  bus_if.man m,
  output logic o
);
  assign o = s[PRI[0]].vld;
endmodule

module top (input logic clk, output logic o0, output logic o1);
  import cfg_pkg::*;
  bus_if #(.CFG(CFG_DEF)) b0 (.clk(clk));
  bus_if #(.CFG(CFG_ALT)) b1 (.clk(clk));
  sink #(.CFG(CFG_DEF)) u0 (.s(b0), .o(o0));
  sink #(.CFG(CFG_ALT)) u1 (.s(b1), .o(o1));
endmodule
