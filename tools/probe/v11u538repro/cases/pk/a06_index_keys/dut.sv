package p;
  parameter logic [3:0] A [2] = '{0: 4'h1, 1: 4'h2};
endpackage
module dut #(parameter logic [3:0] P [2] = p::A) (output logic [3:0] y);
  assign y = P[1];
endmodule
