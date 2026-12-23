package pk;
  typedef struct packed { logic [31:0] SIZE; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{SIZE: 32'd16}) (output logic [3:0] o);
  localparam D = 4;
  assign o = P.SIZE[D-1:0];
endmodule
