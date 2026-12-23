module dut (output logic o);
  logic [7:0] a [0:3];
  logic d [$left(a):$left(a)];
  assign o = d[0];
endmodule
