module dut(input logic a, b, output logic o);
  localparam real Q = 1.0;
  assign o = Q ? a : b;
endmodule
