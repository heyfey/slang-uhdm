module m #(parameter type T = int, U = bit, parameter V = 1, int X = 2) (input T a, output U o);
  assign o = a[0] ^ V[0] ^ X[0];
endmodule
module dut (input int a, output bit o);
  m u (.a(a), .o(o));
endmodule
