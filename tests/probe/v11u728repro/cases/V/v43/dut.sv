package p;
  typedef struct packed { logic [3:0][7:0] Tab; bit [15:0] RO; } cfg_t;
  localparam cfg_t C = '{Tab: {8'hA5, 8'h3C, 8'hF0, 8'h0F}, RO: 16'h00A5};
  localparam cfg_t E = '{Tab: {8'h01, 8'h02, 8'h03, 8'h05}, RO: 16'h0001};
endpackage
module m1 #(parameter p::cfg_t K = p::C) (output logic o);
  assign o = K.Tab[0][0];
endmodule
module m2 import p::*; #(parameter cfg_t Q = C) (output logic o);
  assign o = Q.Tab[2][2];
endmodule
module top (output logic [1:0] o);
  m1 a (.o(o[0]));
  m2 b (.o(o[1]));
endmodule
