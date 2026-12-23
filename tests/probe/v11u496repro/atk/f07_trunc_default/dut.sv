package p1;
  parameter logic [3:0] X = {4'h1, 4'h2};
endpackage
module sub #(parameter logic [3:0] P = 4'h0) (output logic [3:0] q);
  assign q = P;
endmodule
module dut #(parameter logic [3:0] D = p1::X) (output logic [3:0] q);
  sub #(.P(D)) u (.q(q));
endmodule
