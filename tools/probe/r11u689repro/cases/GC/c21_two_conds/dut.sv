package p;
  typedef struct packed { int unsigned W; logic H; } cfg_t;
  localparam cfg_t CFG_DEF = '{W: 3, H: 1'b0};
endpackage
interface bus_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  localparam int K = 1;
  logic dly [0:CFG.W];
  logic [31:0] w;
  assign dly[0] = 1'b1;
  generate
  if (CFG.W > 1) begin : g
    assign dly[1] = dly[0];
  end
  if (CFG.W > 2) begin : g2
    assign dly[2] = dly[1];
  end
  endgenerate
endinterface
module top (output logic o);
  bus_if b ();
  assign o = b.dly[1];
endmodule
