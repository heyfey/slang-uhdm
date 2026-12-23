module dut(input int a, output int y);
  typedef union packed {logic [3:0] a; logic [3:0] b;} up_t;
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      up_t t;
      r = r + 1;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
