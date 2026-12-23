package p;
  parameter logic [3:0] K = 4'h3;
  parameter logic [3:0] A [2] = '{K + 4'h1, K};
endpackage
module dut #(parameter logic [3:0] P [2] = p::A) (output logic [3:0] y);
  assign y = P[0] ^ P[1];
endmodule
