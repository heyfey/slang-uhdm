task automatic ut(input int a, output int b); b = a + 1; endtask
function automatic int uf(int a); return a; endfunction
module top(output int o);
  int r;
  initial begin ut(1, r); end
  assign o = uf(r);
endmodule
