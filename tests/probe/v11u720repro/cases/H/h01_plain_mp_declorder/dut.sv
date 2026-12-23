package p;
  typedef struct packed { int unsigned DLY; } hsk_t;
  typedef struct packed { hsk_t HSK; } cfg_t;
endpackage
interface bus_if import p::*; #(parameter cfg_t CFG = '{HSK: '{DLY: 1}}) (input logic clk);
  typedef struct packed { logic [7:0] dat; } req_t;
  logic [7:0] pa [0:CFG.HSK.DLY];
  logic [7:0] pb [0:CFG.HSK.DLY];
  modport rd (input pa, input pb);
endinterface
module rr (bus_if.rd r, output logic [7:0] o);
  assign o = r.pa[0] ^ r.pb[0];
endmodule
module top import p::*; (input logic clk, output logic [7:0] o);
  localparam cfg_t C1 = '{HSK: '{DLY: 2}};
  bus_if #(.CFG(C1)) b (.clk(clk));
  rr u (.r(b), .o(o));
endmodule

