package p;
  typedef struct packed { int unsigned W; logic H; } cfg_t;
  localparam cfg_t CFG_DEF = '{W: 3, H: 1'b0};
endpackage
interface bus_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  generate
  for (genvar i = 1; i <= CFG.W; i++) begin : g
    assign dly[i] = dly[i-1];
  end
  endgenerate
endinterface
module top (output logic [2:0] o);
  for (genvar k = 0; k < 3; k++) begin : gk
    bus_if b ();
    assign o[k] = b.dly[1];
  end
endmodule
