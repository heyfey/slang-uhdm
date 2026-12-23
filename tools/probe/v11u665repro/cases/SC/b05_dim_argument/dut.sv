module dut (output logic o);
  logic [7:0] a [4][3];
  logic d [$high(a, 2):0];
  assign o = d[0];
endmodule
