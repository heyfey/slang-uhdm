typedef enum logic [1:0] {e_wr, e_rd, e_unc} op_e;
module b #(parameter w_p = 4, localparam pkt_width_lp = w_p + $bits(op_e))
  (input logic [pkt_width_lp-1:0] i, output logic [pkt_width_lp-1:0] o);
  assign o = ~i;
endmodule
