module child #(parameter real P = 1.5) (output realtime a);
  assign a = P;
endmodule
module dut(output realtime a);
  child #(.P(1.0e10)) u(.a(a));
endmodule
