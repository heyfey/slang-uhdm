// v11u502 VA: `function automatic` paren-less, locals written static, automatic and plain.
module top;
  function automatic int f;
    static int sq [$];
    automatic int ar [4];
    int pl [];
    static int ss;
    begin
      sq.push_back(1); ar[0] = 2; pl = new[1]; ss++;
      f = sq.size() + ar[0] + pl.size() + ss;
    end
  endfunction
  int r;
  initial r = f();
endmodule
