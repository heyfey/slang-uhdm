module dut (pin, o);
  typedef logic [7:0] e_t;
  input e_t [1:0][1:0] pin;
  output logic [31:0] o;
  assign o = pin;
endmodule
