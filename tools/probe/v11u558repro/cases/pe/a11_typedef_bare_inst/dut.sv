typedef logic [3:0] nib_t;
module sub(.a(b), d);
  input nib_t b;
  output d;
  assign d = ^b;
endmodule
module top(input nib_t x, output logic o);
  sub u(.a(x), .d(o));
endmodule
