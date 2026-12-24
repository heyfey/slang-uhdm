class Q; endclass
module top(output logic [31:0] o);
  struct packed { logic [3:0] a; } k;
  int n;
  initial begin n = 0; for ($root.top.k = 0; n < 2; n++) n = n; end
  assign o = n;
endmodule
