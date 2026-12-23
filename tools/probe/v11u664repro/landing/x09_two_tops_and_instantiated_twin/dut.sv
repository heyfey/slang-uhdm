module ch(output logic o = 1'b1, output logic [3:0] p = 4'h5);
endmodule
module top(output logic o = 1'b1, output logic [3:0] p = 4'h5, output logic q, output logic [3:0] r, output logic q2, output logic [3:0] r2);
  ch c0 (.o(q), .p(r));
  ch c1 (.o(q2), .p(r2));
endmodule
module top2(output logic o = 1'b0);
endmodule
