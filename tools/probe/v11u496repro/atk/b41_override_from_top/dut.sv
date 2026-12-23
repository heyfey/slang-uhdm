package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
  parameter logic [3:0] Y = {2'b10, C0};
endpackage
module sub #(parameter logic [3:0] P = p1::X) (output logic [3:0] q);
  assign q = P;
endmodule
module dut (output logic [3:0] a, output logic [3:0] b);
  sub #(.P(p1::Y)) u1 (.q(a));
  sub u2 (.q(b));
endmodule
