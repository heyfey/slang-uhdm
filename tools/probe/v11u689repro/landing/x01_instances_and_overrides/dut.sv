package p;
  typedef struct packed { int unsigned W; logic H; } cfg_t;
  localparam cfg_t CFG_DEF = '{W: 3, H: 1'b0};
  localparam cfg_t CFG_TWO = '{W: 2, H: 1'b1};
endpackage
interface bus_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  for (genvar i = 1; i <= CFG.W; i++) begin : g
    assign dly[i] = dly[i-1];
  end
endinterface
module top (output logic [4:0] o);
  bus_if b0 ();
  bus_if #(.CFG(p::CFG_TWO)) b1 ();
  bus_if #(.CFG('{W: 4, H: 1'b1})) b2 ();
  bus_if b3 ();
  for (genvar k = 0; k < 2; k++) begin : gk
    bus_if #(.CFG(p::CFG_TWO)) bk ();
  end
  assign o = {b0.dly[1], b1.dly[1], b2.dly[1], b3.dly[1], gk[0].bk.dly[1]};
endmodule
