module dut(input logic [3:0] a, output logic [3:0] y);
  let twice(x) = x + x;
  always_comb y = twice(a);
endmodule
