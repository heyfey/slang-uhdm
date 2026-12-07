
module sub(input logic p [2], output logic q [2]);
  assign q = p;
endmodule
module dut(input logic a [2], output logic y [2], output logic z [2], output logic w [2], output int bw);
  logic n [2];
  assign n = a;
  sub u (.p(n), .q(y));
  assign z = n;
  always_comb w = a;
  assign bw = $bits(a);
endmodule
