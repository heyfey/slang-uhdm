module c(output logic [7:0] wa);
  assign wa = $bits(4'h1);
endmodule
module top(output logic [7:0] a, b);
  c u1(a);
  c u2(b);
endmodule
