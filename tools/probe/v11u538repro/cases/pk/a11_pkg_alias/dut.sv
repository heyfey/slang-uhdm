package p;
  parameter logic [3:0] A [2] = '{4'h1, 4'h2};
  parameter logic [3:0] B [2] = A;
endpackage
module dut #(parameter logic [3:0] P [2] = p::B) (output logic [3:0] y);
  assign y = P[0] ^ P[1];
endmodule
