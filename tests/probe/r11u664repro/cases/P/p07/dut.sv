module child(b);
  output reg b = 1;
endmodule
module dut(output o);
  child u(.b(o));
endmodule
