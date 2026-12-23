module sub(output logic [3:0] q);
  enum logic [1:0] {CM0, CM1} [1:0] cv;
  assign cv = '0;
  assign q = cv;
endmodule
module top(output logic [3:0] a, output logic [3:0] b);
  sub u1(.q(a));
  sub u2(.q(b));
endmodule
