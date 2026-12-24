class Q; endclass
module top(output logic [31:0] o);
  string k;
  int n;
  initial begin n = 0; for ($root.top.k = ""; n < 2; n++) n = n; end
  assign o = n;
endmodule
