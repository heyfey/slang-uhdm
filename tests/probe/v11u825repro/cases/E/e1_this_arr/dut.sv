class Q; endclass
module top(output logic [31:0] o);
  class c;
    int k [2];
    function int run(); int n = 0; for (this.k[1] = 0; this.k[1] < 2; this.k[1]++) n++; return n; endfunction
  endclass
  initial begin c h = new; o = h.run(); end
endmodule
