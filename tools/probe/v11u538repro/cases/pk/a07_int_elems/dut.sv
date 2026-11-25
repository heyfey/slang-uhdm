package p;
  parameter int A [3] = '{1, 2, 3};
endpackage
module dut #(parameter int P [3] = p::A) (output int y);
  assign y = P[0] + P[2];
endmodule
