module dut(input logic [3:0] a, output logic [3:0] y);
  let twice(x) = x + x;
  assign y = $signed(twice(a)) + 1;
endmodule
