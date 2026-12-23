package pk;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
endpackage
module sub(input pk::u x, output logic y);
  assign y = x matches tagged a .v ? v[0] : 1'b0;
endmodule
module top;
  pk::u x; logic y;
  sub s(.x(x), .y(y));
endmodule
