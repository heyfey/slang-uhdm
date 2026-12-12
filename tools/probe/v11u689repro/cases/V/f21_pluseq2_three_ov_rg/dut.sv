package p;
  typedef struct packed { int unsigned W; logic H; } cfg_t;
  localparam cfg_t CFG_DEF = '{W: 3, H: 1'b0};
endpackage
interface bus_if #(parameter p::cfg_t CFG = p::CFG_DEF, parameter int K = 1);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  generate
  for (genvar i = 1; i <= CFG.W; i += 2) begin : g assign dly[i] = dly[i-1]; end
  endgenerate
endinterface
module top (output logic o);
  bus_if b ();
  bus_if #(.CFG('{W: 4, H: 1'b1})) c ();
  bus_if #(.CFG('{W: 1, H: 1'b1})) d ();
  assign o = b.dly[1] ^ c.dly[1] ^ d.dly[1];
endmodule
