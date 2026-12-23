package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
endpackage
module sub #(parameter logic [3:0] P = p1::X) (output logic [3:0] q);
  assign q = P;
endmodule
module dut (output logic [3:0] a, output logic [3:0] b, output logic [3:0] c);
  sub u1 (.q(a));
  sub #(.P(4'h3)) u2 (.q(b));
  sub #(.P(p1::X)) u3 (.q(c));
endmodule
