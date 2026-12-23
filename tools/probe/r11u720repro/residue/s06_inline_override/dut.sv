package p;
  typedef struct packed { int unsigned DLY; } hsk_t;
  typedef struct packed { hsk_t HSK; } cfg_t;
endpackage
interface bus_if import p::*; #(parameter cfg_t CFG = '{HSK: '{DLY: 1}}) (input logic clk);
  logic [7:0] a [0:CFG.HSK.DLY];
  logic [7:0] b [0:CFG.HSK.DLY];
endinterface

module dut import p::*; (input logic clk, output logic [7:0] o);
  localparam cfg_t C1 = '{HSK: '{DLY: 1}};
  bus_if #(.CFG('{HSK: '{DLY: 1}})) bs (.clk(clk));
  assign o = bs.a[0] ^ bs.b[0];
endmodule
