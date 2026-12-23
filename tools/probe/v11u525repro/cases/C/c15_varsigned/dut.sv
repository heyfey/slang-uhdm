module dut(input logic [3:0] a, output logic [3:0] y);
  var logic signed [3:0] v;
  always_comb v = a;
  assign y = v;
endmodule
