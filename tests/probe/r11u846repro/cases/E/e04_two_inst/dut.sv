module s(input logic a, output logic o);
  assign o = a;
  $info("s");
endmodule
module m(input logic a, output logic o1, o2);
  s u1(a, o1);
  s u2(a, o2);
endmodule
