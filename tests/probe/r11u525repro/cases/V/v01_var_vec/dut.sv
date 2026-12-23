module dut(input logic [3:0] a, output logic [3:0] y);
  var logic [3:0] v;
  always_comb v = a + 4'd1;
  assign y = v;
endmodule
