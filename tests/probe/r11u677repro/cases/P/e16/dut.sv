module child(a, , b);
  input a;
  output b;
  assign b = a;
endmodule
module dut(input i, output o);
  if (1) begin : g
    child u0(i, , o);
  end
endmodule
