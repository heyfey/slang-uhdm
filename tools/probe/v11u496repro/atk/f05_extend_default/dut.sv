package p1;
  parameter logic [7:0] X = {2'b01, 2'b10};
endpackage
module sub #(parameter logic [7:0] P = 8'h0) (output logic [7:0] q);
  assign q = P;
endmodule
module dut #(parameter logic [7:0] D = p1::X) (output logic [7:0] q);
  sub #(.P(D)) u (.q(q));
endmodule
