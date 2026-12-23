module sub(input logic [3:0] a, output logic [3:0] y);
  let twice(x) = x + x;
  assign y = twice(a);
endmodule
module dut(input logic [3:0] a, output logic [3:0] y1, y2);
  sub u1(a, y1);
  sub u2(a, y2);
endmodule
