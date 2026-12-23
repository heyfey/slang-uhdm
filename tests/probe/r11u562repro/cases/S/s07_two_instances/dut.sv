// § specparamIsLocalparam562
// a child with a specparam instantiated twice
module ch(input a, output y);
  specparam d = 5;
  assign y = a;
  specify
    (a => y) = d;
  endspecify
endmodule
module top(input a, b, output y, z);
  ch u1(a, y);
  ch u2(b, z);
endmodule
