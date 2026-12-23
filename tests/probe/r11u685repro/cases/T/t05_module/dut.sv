module m #(parameter int W = 8) (input logic [7:0] d, output logic [7:0] q);
  typedef logic [W-1:0] a_t;
  a_t a;
  assign a = d;
  assign q = a;
endmodule
module dut (input logic [7:0] d, output logic [7:0] q);
  m i(d, q);
endmodule
