package p;
  typedef struct packed { logic [3:0][7:0] Tab; bit [15:0] RO; } cfg_t;
  localparam cfg_t C = '{Tab: {8'hA5, 8'h3C, 8'hF0, 8'h0F}, RO: 16'h00A5};
  localparam cfg_t E = '{Tab: {8'h01, 8'h02, 8'h03, 8'h05}, RO: 16'h0001};
endpackage
module m #(parameter p::cfg_t K = p::C) (output logic o);
  assign o = K.Tab[0][0];
endmodule
module top (output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : gl
    m u (.o(o[i]));
  end
endmodule
