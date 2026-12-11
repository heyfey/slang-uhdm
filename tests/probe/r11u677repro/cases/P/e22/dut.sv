module child(a, , b);
  input a;
  output b;
  assign b = a;
endmodule
module dut(input i, output [2:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    child u(.a(i), .b(o[k]));
  end
endmodule
