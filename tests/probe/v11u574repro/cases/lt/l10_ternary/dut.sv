module dut(input logic c, input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  let twice(x) = x + x;
  assign y = c ? twice(a) : b;
endmodule
