module dut(input logic [7:0] x, output logic [7:0] y);
  typedef logic [3:0] v_t;
  wire v_t [1:0] w;
  assign w = x;
  assign y = w;
endmodule
