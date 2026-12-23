module dut(input logic a, input logic b, output wire o);
  and g1(o, a & b, 1'b1, ~a);
endmodule
