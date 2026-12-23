module dut (output logic o);
  localparam int P [4] = '{1, 2, 3, 4};
  logic d [$high(P):0];
  assign o = d[0];
endmodule
