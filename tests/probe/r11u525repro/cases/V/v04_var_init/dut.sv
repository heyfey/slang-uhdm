module dut(input logic [3:0] a, output logic [3:0] y);
  var logic [3:0] v = 4'h3;
  assign y = v ^ a;
endmodule
