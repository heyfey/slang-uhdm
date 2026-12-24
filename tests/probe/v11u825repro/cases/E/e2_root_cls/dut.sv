class Q; endclass
module top(output logic [31:0] o);
  Q k;
  int n;
  initial begin n = 0; for ($root.top.k = null; n < 2; n++) n = n; end
  assign o = n;
endmodule
