typedef int arr_t [2];
module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      arr_t t;
      t[0] = r;
      r = r - 1;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
