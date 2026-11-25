module dut (input logic [3:-2] r, output logic [3:0] w);
  assign w = r[3:0];
endmodule
