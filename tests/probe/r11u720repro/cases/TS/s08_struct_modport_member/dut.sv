package p;
  typedef struct packed { int unsigned DLY; } hsk_t;
  typedef struct packed { hsk_t HSK; } cfg_t;
endpackage
interface bus_if import p::*; #(parameter cfg_t CFG = '{HSK: '{DLY: 1}}) (input logic clk);
  logic [7:0] a [0:CFG.HSK.DLY];
  typedef struct packed { logic [7:0] dat; } req_t;
  req_t b [0:CFG.HSK.DLY];
  modport sub (input a, input b);
endinterface
module rr (bus_if.sub sub, output logic [7:0] o);
  assign o = sub.a[0] ^ sub.b[0].dat;
endmodule
module dut import p::*; (input logic clk, output logic [7:0] o);
  localparam cfg_t C1 = '{HSK: '{DLY: 1}};
  bus_if #(.CFG(C1)) bs (.clk(clk));
  rr u (.sub(bs), .o(o));
endmodule
