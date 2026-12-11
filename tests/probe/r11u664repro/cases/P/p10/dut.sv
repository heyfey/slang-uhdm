module child(b);
  output reg b = 1;
endmodule
module dut(output o);
  child u();
  assign o = 1'b0;
endmodule
