module dut(input logic [3:0] a, b, c, output logic d);
  let op(x, y, z) = |((x | y) & z);
  assign d = op(.x(a), .y(b), .z(c));
endmodule
