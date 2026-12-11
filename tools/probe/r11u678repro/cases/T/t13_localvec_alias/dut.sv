module dut (input logic [7:0] a, output logic [7:0] y);
  typedef logic [7:0] v_t;
  typedef v_t a_t;
  a_t c;
  assign c = a;
  assign y = c;
endmodule
