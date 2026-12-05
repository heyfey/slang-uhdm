package pk;
  typedef struct packed { logic [31:0] SIZE; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{SIZE: 32'd22}) (output logic [1:0] o);
  assign o = P.SIZE[3:0];
endmodule
