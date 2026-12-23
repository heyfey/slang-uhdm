module dut(input logic [7:0] a, output logic [7:0] y [0:1]);
  assign y = '{1: a & 8'h0f, default: a};
endmodule
