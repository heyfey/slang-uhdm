module top;
  typedef struct { int a, b; } S;
  S s1 = '{2{1}}, s2 = '{2{1}};
  S s3;
  initial s3 = '{2{4}};
endmodule
