package p;
  typedef struct packed { logic [3:0][7:0] Tab; bit [15:0] RO; } cfg_t;
  localparam cfg_t C = '{Tab: {8'hA5, 8'h3C, 8'hF0, 8'h0F}, RO: 16'h00A5};
endpackage
module m #(parameter p::cfg_t K = p::C) (output logic o);
  assign o = K.Tab[2][5];
endmodule
module top (output logic [2:0] o);
  m a (.o(o[0]));
  m #(.K('{Tab: {8'h00, 8'h00, 8'h00, 8'h01}, RO: 16'h1})) b (.o(o[1]));
  m #(.K('{Tab: {8'h00, 8'h00, 8'h00, 8'h02}, RO: 16'h1})) c (.o(o[2]));
endmodule
