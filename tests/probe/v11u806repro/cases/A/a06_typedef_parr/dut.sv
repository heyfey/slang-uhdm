module dut(input logic [7:0] a, input logic [7:0] b, input logic [3:0] c, output logic [7:0] y);
  typedef logic [3:0][1:0] t2_t;
  t2_t u;
  assign u = '{3: c[1:0], default: c[3:2]};
  assign y = u;
endmodule
