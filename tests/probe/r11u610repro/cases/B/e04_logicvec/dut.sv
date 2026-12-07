
module sub(input logic [7:0] p [2], output logic [7:0] q [2]);
  assign q = p;
endmodule
module dut(input logic [7:0] a [2], output logic [7:0] y [2], output logic [7:0] z [2], output logic [7:0] w [2], output int bw);
  logic [7:0] n [2];
  assign n = a;
  sub u (.p(n), .q(y));
  assign z = n;
  always_comb w = a;
  assign bw = $bits(a);
endmodule
