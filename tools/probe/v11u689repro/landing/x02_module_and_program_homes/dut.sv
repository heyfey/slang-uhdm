package p;
  typedef struct packed { int unsigned W; logic H; } cfg_t;
  localparam cfg_t CFG_DEF = '{W: 3, H: 1'b0};
endpackage
module leaf #(parameter p::cfg_t CFG = p::CFG_DEF) (output logic o);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  for (genvar i = 1; i <= CFG.W; i++) begin : g
    assign dly[i] = dly[i-1];
  end
  assign o = dly[CFG.W];
endmodule
module leaf2 #(parameter p::cfg_t CFG = p::CFG_DEF) (output logic o);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  if (CFG.W > 1) begin : g
    assign dly[1] = dly[0];
  end
  assign o = dly[0];
endmodule
interface inner_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  for (genvar i = 1; i <= CFG.W; i++) begin : g
    assign dly[i] = dly[i-1];
  end
endinterface
interface outer_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  inner_if #(.CFG(CFG)) in ();
endinterface
module top (output logic [3:0] o);
  leaf u0 (o[0]);
  leaf #(.CFG('{W: 2, H: 1'b1})) u1 (o[1]);
  leaf2 u2 (o[2]);
  outer_if oi ();
  assign o[3] = oi.in.dly[1];
endmodule
