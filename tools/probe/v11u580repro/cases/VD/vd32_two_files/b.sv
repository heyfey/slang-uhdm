// b
parameter int N = 2;
module m2(input logic a [N], output logic b);
  assign b = a[1];
endmodule
