typedef struct packed { int a; } s_t;
module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      s_t t;
      t.a = r;
      r = r - 1;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
