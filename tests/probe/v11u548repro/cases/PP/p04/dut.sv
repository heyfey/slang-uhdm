module m #(type T = int, parameter W = 4, type U = bit [W-1:0]) (input T a, output U o);
  assign o = a;
endmodule
module dut (input int a, output bit [3:0] o);
  m u (.a(a), .o(o));
endmodule
