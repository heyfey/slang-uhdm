module top(output logic [7:0] bus);
  enum logic [1:0] {Q0, Q1, Q2} qv;
  assign bus[1:0] = Q2;
  assign qv = Q1;
endmodule
