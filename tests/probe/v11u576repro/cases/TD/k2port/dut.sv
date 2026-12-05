typedef logic [7:0] byte_t;
module dut (input byte_t [1:0][1:0] pin, output logic [31:0] o);
  assign o = pin;
endmodule
