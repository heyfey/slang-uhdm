module top(output logic [7:0] o);
  enum logic [7:0] {E0 = 8'h10 + 8'h01, E1} ev;
  assign ev = E1;
  assign o = ev;
endmodule
