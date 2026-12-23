module c3 #(parameter P = 1) (input logic a, output logic y);
  assign y = a ^ P[0];
endmodule
module c2 #(parameter P = 2) (input logic a, output logic y);
  c3 #(.P(P+1)) u3 (.a(a), .y(y));
endmodule
module c1 (input logic a, output logic y);
  logic m;
  c2 #(.P(4)) u2 (.a(a), .y(m));
  c2 #(.P(5)) u2b (.a(m), .y(y));
endmodule
module dut (input logic a, output logic y, z);
  c1 x1 (.a(a), .y(y));
  c1 x2 (.a(y), .y(z));
endmodule
