module dut (input a, input b, output o, output p);
generate
  assign p = a;
  and g1 (o, a, b);
endgenerate
endmodule
module top; endmodule
