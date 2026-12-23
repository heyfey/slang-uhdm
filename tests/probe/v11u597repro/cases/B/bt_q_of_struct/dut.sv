module dut(input int a, output int y);
  typedef struct packed {logic [3:0] a; logic b;} sp_t;
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      sp_t t[$];
      r = r + 1;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
