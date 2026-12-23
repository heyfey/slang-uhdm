module dut(input logic a, b, output logic o);
  localparam real Q = 0.25;
  assign o = Q ? a : b;
endmodule
