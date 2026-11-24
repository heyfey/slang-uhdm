package cfg_pkg;
  parameter logic [3:0][7:0] LUT = {8'hA1, 8'hB2, 8'hC3, 8'hD4};
endpackage
module leaf #(parameter int SEL = 0) (output logic [7:0] q);
  assign q = cfg_pkg::LUT[SEL];
endmodule
module top(output logic [7:0] q0, q1);
  leaf #(.SEL(1)) u0(.q(q0));
  leaf #(.SEL(3)) u1(.q(q1));
endmodule
