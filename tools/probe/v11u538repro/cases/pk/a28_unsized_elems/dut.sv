package p;
  parameter logic [7:0] A [4] = '{1, 2, 'h3, 8'd4};
endpackage
module dut #(parameter logic [7:0] P [4] = p::A) (output logic [7:0] y);
  assign y = P[0] + P[3];
endmodule
