module top #(parameter type T = real) (input T d [2], output T q [2]);
  T x [2];
  assign x = d;
  assign q = x;
endmodule
