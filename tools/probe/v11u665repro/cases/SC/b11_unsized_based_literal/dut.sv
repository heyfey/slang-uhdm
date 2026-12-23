module dut (output logic o);
  logic [7:0] a [4];
  logic d [$high(a) + 'd1:0];
  logic e [$high(a) + 4'h1:0];
  assign o = d[0] & e[0];
endmodule
