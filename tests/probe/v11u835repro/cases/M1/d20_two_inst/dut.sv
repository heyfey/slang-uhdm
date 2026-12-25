parameter logic [7:0] P = 8'hA5;
module sub(output logic [15:0] q);
  assign q = P;
endmodule
module top(output logic [15:0] o, output logic [15:0] p);
  sub u1(.q(o));
  sub u2(.q(p));
endmodule
