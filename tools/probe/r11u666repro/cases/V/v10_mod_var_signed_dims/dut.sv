module dut(input logic [7:0] a, output logic [7:0] z);
  var signed [7:0] x;
  assign x = a;
  assign z = x;
endmodule
