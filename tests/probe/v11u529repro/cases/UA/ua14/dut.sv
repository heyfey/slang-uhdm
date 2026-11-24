module sub(output logic [39:0] o);
  assign o = 'h80000000;
endmodule
module top(output logic [39:0] a, output logic [39:0] b, output logic [39:0] c);
  sub s1(a);
  sub s2(b);
  sub s3(c);
endmodule
