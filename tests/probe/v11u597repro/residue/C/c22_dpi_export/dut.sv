module dut(input int a, output int y);
  export "DPI-C" function f;
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
