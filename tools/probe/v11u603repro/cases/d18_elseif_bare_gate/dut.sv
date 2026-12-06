module dut(input logic a, input logic b, output wire y);
  parameter Q = 2;
  if (Q == 1) assign y = a;
  else if (Q == 2) and g(y, a, b);
endmodule
