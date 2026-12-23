package p;
  typedef struct packed { logic [3:0][7:0] Tab; bit [15:0] RO; } cfg_t;
  localparam cfg_t C = '{Tab: {8'hA5, 8'h3C, 8'hF0, 8'h0F}, RO: 16'h00A5};
endpackage
module m #(parameter p::cfg_t K = p::C) (output logic o, output logic [3:0] o4);
  assign o = K.Tab[2][5];
  assign o4 = K.Tab[1][7:4];
endmodule
