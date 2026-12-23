module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      var logic t;
      t = 1'b1;
      r = t;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
