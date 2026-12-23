module sub #(parameter [1:0][7:0] P = 16'h1234) (output logic [7:0] o);
  assign o = P[1];
endmodule
module dut (output logic [7:0] o1, o2);
  sub u1 (.o(o1));
  sub #(.P(16'h5678)) u2 (.o(o2));
endmodule
