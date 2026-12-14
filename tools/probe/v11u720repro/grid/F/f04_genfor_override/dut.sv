package p;
  typedef struct packed { int unsigned DLY; int unsigned W; } hsk_t;
  typedef struct packed { hsk_t HSK; } cfg_t;
  localparam cfg_t PC = '{HSK: '{DLY: 2, W: 1}};
endpackage
interface bus_if import p::*; #(parameter cfg_t CFG = '{HSK: '{DLY: 1, W: 1}}) (input logic clk);
  typedef struct packed { logic [7:0] dat; } req_t;
  logic [7:0] pa [0:CFG.HSK.DLY];
  req_t sa [0:CFG.HSK.DLY];
  logic [7:0] pb [CFG.HSK.DLY:0];
  modport rd (input pa, input sa, input pb);
endinterface
module rr (bus_if.rd r, output logic [7:0] o);
  assign o = r.pa[0] ^ r.sa[0].dat ^ r.pb[0];
endmodule
module top import p::*; (input logic clk, output logic [7:0] o [3]);
  localparam cfg_t C1 = '{HSK: '{DLY: 2, W: 1}};
  for (genvar i = 0; i < 3; i++) begin : g
    bus_if #(.CFG(C1)) b (.clk(clk));
    rr u (.r(b), .o(o[i]));
  end
endmodule
