class Q; endclass
module top(output logic [31:0] o);
  class c;
    string k;
    function int run(); int n = 0; for (this.k = ""; this.k != "a"; this.k = "a") n++; return n; endfunction
  endclass
  initial begin c h = new; o = h.run(); end
endmodule
