package p;
  typedef struct packed { logic [3:0][7:0] Tab; bit [15:0] RO; } cfg_t;
  localparam cfg_t C = '{Tab: {8'hA5, 8'h3C, 8'hF0, 8'h0F}, RO: 16'h00A5};
endpackage
module m #(parameter p::cfg_t K = p::C) (input logic [1:0] r, input logic [2:0] s, output logic o);
  assign o = K.Tab[r][s];
endmodule
