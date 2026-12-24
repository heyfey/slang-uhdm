class Q; endclass
module top(output logic [31:0] o);
  class c;
    int k;
    function int run(); int n = 0; for (k = 0; k < 2; k++) n++; return n; endfunction
  endclass
  initial begin c h = new; o = h.run(); end
endmodule
