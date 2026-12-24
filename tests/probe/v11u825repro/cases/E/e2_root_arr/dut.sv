class Q; endclass
module top(output logic [31:0] o);
  int k [2];
  int n;
  initial begin n = 0; for ($root.top.k[1] = 0; n < 2; n++) n = n; end
  assign o = n;
endmodule
