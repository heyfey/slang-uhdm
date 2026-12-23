module dut(input logic a);
  initial $display("abc\
defg %d", a);
endmodule
