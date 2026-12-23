package p;
  typedef struct packed { logic [3:0][7:0] Tab; bit [15:0] RO; } cfg_t;
  localparam cfg_t C = '{Tab: 32'hA53CF00F, RO: 16'h00A5};
  localparam cfg_t D = '{Tab: 32'h00000001, RO: 16'h00A5};
endpackage
module m #(parameter p::cfg_t K = p::D) (output logic o);
  assign o = K.Tab[0][1];
endmodule
