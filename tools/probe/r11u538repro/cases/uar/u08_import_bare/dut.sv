package p;
  parameter logic [3:0] A [2] = '{4'h1, 4'h2};
endpackage
module sub import p::*; #(parameter logic [3:0] P [2] = A) (output logic [3:0] y);
  assign y = P[0] ^ P[1];
endmodule
module dut import p::*; #(parameter logic [3:0] Q [2] = A) (output logic [3:0] y);
  sub #(.P(Q)) u(.y(y));
endmodule
