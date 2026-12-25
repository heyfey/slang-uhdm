module sub(output logic [7:0] q);
  logic [9:4] arr;
  assign q = $left(arr);
endmodule
module top(output logic [7:0] q, output logic [7:0] p);
  sub u1(.q(q));
  sub u2(.q(p));
endmodule
