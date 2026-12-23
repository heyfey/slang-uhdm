package pk;
  typedef struct packed { logic [15:0] W; logic [7:0] T; } cfg_t;
  localparam cfg_t DC = '{W: 16'h00A4, T: 8'd5};
endpackage
module dut #(parameter pk::cfg_t P = pk::DC) (output logic o);
  assign o = P.W[2];
endmodule
