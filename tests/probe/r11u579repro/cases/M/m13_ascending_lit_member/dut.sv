package pk;
  typedef struct packed { logic [0:15] SIZE; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{SIZE: 16'h00F3}) (output logic [3:0] o);
  assign o = P.SIZE[12:15];
endmodule
