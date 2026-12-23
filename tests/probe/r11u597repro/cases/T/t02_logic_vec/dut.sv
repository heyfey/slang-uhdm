module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      logic [7:0] t;
      t = r[7:0];
      r = r - 1;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
