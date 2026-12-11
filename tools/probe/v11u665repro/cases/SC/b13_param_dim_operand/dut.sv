module dut #(parameter N = 4) (output logic o);
  logic [7:0] a [N];
  logic d [$high(a):0];
  assign o = d[0];
endmodule
