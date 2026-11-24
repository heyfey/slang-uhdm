module dut(input logic [3:0] a, output logic [3:0] y);
  var int v;
  always_comb v = a;
  assign y = v[3:0];
endmodule
