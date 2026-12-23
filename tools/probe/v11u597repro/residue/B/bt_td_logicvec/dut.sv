module dut(input int a, output int y);
  typedef logic [3:0] lv_t;
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      lv_t t;
      r = r + 1;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
