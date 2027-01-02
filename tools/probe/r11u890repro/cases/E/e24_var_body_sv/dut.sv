module test(input b, output c);
  var v;
  always @* v = b;
  assign c = v;
endmodule
