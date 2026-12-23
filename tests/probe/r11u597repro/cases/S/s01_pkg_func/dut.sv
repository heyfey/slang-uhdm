package p;
  function automatic int f(int x);
    int r;
    r = x;
    while (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
    return r;
  endfunction
endpackage
module dut(input int a, output int y);
  assign y = p::f(a);
endmodule
