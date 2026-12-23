module dut(input int a, output int y);
  typedef struct {int a; logic b;} su_t;
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      su_t t[2];
      r = r + 1;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
