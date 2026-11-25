package p;
  parameter logic [3:0] A [2] = '{4'h1, 4'h2};
endpackage
module dut #(parameter logic [3:0] P [2] = p::A) (output logic [3:0] y, z);
  assign y = P[0];
  assign z = p::A[1];
endmodule
