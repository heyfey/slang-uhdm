module child(a, b, , c);
  input a, b, c;
endmodule
module dut(input i);
  for (genvar k = 0; k < 3; k++) begin : g
    child u(i, i);
  end
endmodule
