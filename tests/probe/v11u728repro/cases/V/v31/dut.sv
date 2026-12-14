package p;
  typedef struct packed { bit [3:0][7:0] Tab; bit [15:0] RO; } cfg_t;
  localparam cfg_t C = '{Tab: {8'hA5, 8'h3C, 8'hF0, 8'h0F}, RO: 16'h00A5};
  localparam cfg_t D = '{Tab: {8'h00, 8'h00, 8'h00, 8'h01}, RO: 16'h00A5};
endpackage
module m #(parameter p::cfg_t K = p::D) (output logic o);
  assign o = K.Tab[0][0];
endmodule
