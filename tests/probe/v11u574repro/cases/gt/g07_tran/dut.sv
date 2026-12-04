module dut(inout wire a, inout wire b, input logic en);
  tranif1 t1(a, b, 1'b1);
  rtranif0 t2(a, b, 1'b0);
endmodule
