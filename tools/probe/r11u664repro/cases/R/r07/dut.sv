module child(a, , b);
  input a;
  output b;
  assign b = a;
endmodule
module dut(input i, output [4:0] o);
  child u0(i, , o[0]);
  child u1(.a(i), .b(o[1]));
  for (genvar k = 2; k < 5; k++) begin : g
    child u(i, , o[k]);
  end
endmodule
