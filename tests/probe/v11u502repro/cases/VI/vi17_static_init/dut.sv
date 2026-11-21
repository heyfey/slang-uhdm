// v11u502 VI: written-static and plain initialised locals in an automatic paren-less function.
module top;
  function automatic int f;
    static int cnt = 0;
    int k = 1;
    begin
      cnt = cnt + k;
      f = cnt;
    end
  endfunction
  int r;
  initial r = f();
endmodule
