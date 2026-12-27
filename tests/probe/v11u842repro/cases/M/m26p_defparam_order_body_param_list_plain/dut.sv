`define LD parameter int X = 1; parameter int I = 2;
module sub(output logic [7:0] o);
  parameter int J0 = 0;
  parameter int X = 1; parameter int I = 2;
  parameter int J = 3;
  assign o = 8'(J0 + X + I + J);
endmodule
module top(output logic [7:0] o);
  sub #(.X(5), .J(6)) u(.o(o));
endmodule
