module dut (input logic [3:0][7:0] a, b, output logic o);
  assign o = a[0][1] ^ b[1][0];
endmodule
