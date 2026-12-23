package pk;
  typedef struct packed { logic [31:0] SIZE; logic [7:0] T; } cfg_t;
  localparam cfg_t DC = '{SIZE: 32'h1234, T: 8'd5};
endpackage
module dut #(parameter pk::cfg_t P = pk::DC) (output logic [7:0] o);
  assign o = P.SIZE[11:4];
endmodule
