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
  localparam cfg_t C2 = '{HSK: '{DLY: 2}};
  bus_if #(.CFG(C1)) bs (.clk(clk));
  bus_if #(.CFG(C2)) bm (.clk(clk));
  bus_if #(.CFG(C1)) bt (.clk(clk));
  assign o = bs.a[0] ^ bm.b[0] ^ bt.a[0];
endmodule
