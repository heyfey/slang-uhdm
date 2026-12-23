package pk;
  typedef struct packed { logic [31:0] SIZE; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{SIZE: 32'd22, T: 8'd5}) (output logic [3:0] o);
  assign o = P.SIZE[3:0];
endmodule
