module other(input logic [7:0] a, output logic [7:0] y);
  assign y = const'(a);
endmodule
module dut(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule
