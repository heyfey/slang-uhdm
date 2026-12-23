module dut(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y, z);
  let twice(x) = x + x;
  assign y = twice(a);
  assign z = a + b;
endmodule
