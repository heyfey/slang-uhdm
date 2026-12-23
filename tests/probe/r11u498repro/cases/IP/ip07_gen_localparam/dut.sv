package p;
  typedef struct packed { int DAT; int ADR; } cfg_t;
endpackage
module top #(parameter p::cfg_t CFG = '{DAT: 8, ADR: 4})(output int o);
  if (1) begin : g
    localparam int W = CFG.ADR + 1;
    assign o = W;
  end
endmodule
