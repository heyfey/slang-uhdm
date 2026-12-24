// § forInitPathBaseLhs825: `this.k` with a logic vector property (golden's int_var whatever the type)
module top(output int o);
  class c;
    logic [3:0] k;
    function int run(); int n = 0; for (this.k = 0; this.k < 3; this.k++) n++; return n; endfunction
  endclass
  initial begin c h = new; o = h.run(); end
endmodule
