package p;
  typedef struct packed { int unsigned W; logic H; } cfg_t;
  localparam cfg_t CFG_DEF = '{W: 3, H: 1'b0};
endpackage
module m #(parameter p::cfg_t CFG = p::CFG_DEF) (output logic o);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  if (CFG.W > 1) begin : g assign dly[1] = dly[0]; end
  assign o = dly[1];
endmodule
module top (output logic o);
  m u (.o(o));
endmodule
