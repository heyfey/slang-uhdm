module child(a, b, , c);
  input a, b, c;
endmodule
module dut(input i);
  if (1) begin : g
    child u(i, i);
  end
endmodule
