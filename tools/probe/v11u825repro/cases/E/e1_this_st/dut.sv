class Q; endclass
module top(output logic [31:0] o);
  class c;
    struct packed { logic [3:0] a; } k;
    function int run(); int n = 0; for (this.k = 0; this.k != 1; this.k = 1) n++; return n; endfunction
  endclass
  initial begin c h = new; o = h.run(); end
endmodule
