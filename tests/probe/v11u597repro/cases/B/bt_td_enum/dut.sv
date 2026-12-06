module dut(input int a, output int y);
  typedef enum {E0, E1} en_t;
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      en_t t;
      r = r + 1;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
