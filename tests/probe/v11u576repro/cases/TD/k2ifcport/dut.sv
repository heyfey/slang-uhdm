typedef logic [7:0] e_t;
module dut (input e_t [1:0][1:0] pin, output e_t [1:0][1:0] po);
  assign po = pin;
endmodule
