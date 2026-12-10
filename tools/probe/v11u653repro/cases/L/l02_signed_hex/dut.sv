module top(output logic [7:0] o);
  enum logic signed [7:0] {SH = 8'shF0, SH2} sv;
  assign sv = SH;
  assign o = sv;
endmodule
