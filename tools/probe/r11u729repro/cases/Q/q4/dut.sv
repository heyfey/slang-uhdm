module sub #(
  parameter int unsigned P [1:0][0:1] = '{default: 32'd5}
) (output logic [31:0] o);
  assign o = P[0][1];
endmodule
module dut (output logic [31:0] o1, output logic [31:0] o2);
  sub u1 (.o(o1));
  sub u2 (.o(o2));
endmodule
