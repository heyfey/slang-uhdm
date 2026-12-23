module top(output logic [3:0] w);
  struct packed { enum logic [1:0] { A, B } [1:0] f; } s;
  assign w = s;
endmodule
