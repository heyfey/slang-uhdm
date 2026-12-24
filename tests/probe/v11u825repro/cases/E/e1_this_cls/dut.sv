class Q; endclass
module top(output logic [31:0] o);
  class c;
    Q k;
    function int run(); int n = 0; for (this.k = null; this.k == null; this.k = null) n++; return n; endfunction
  endclass
  initial begin c h = new; o = h.run(); end
endmodule
