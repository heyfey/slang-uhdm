// § specparamIsLocalparam562
// a parameterized child with a specparam, overridden and default
module ch #(parameter W = 1) (input a, output y);
  specparam d = 5;
  assign y = a;
endmodule
module top(input a, b, output y, z);
  ch #(2) u1(a, y);
  ch u2(b, z);
endmodule
