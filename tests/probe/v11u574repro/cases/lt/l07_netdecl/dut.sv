module dut(input logic [3:0] a, output logic [3:0] y);
  let twice(x) = x + x;
  wire [3:0] w = twice(a);
  assign y = w;
endmodule
