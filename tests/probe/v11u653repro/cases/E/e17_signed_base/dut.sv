module top(output logic [7:0] o);
  enum logic signed [3:0] {SM0 = -1, SM1 = 2} [1:0] sv;
  assign sv = '0;
  assign o = sv;
endmodule
