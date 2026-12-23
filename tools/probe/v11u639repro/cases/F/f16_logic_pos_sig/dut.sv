typedef logic [3:0] t4_t;
module dut (input logic x, output logic [3:0] o);
  assign o = t4_t'{x, 1'b0, x, 1'b1};
endmodule
