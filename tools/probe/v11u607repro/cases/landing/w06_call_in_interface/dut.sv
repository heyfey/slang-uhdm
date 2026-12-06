interface calc_if (input int x);
  function automatic int bump(int a, int k = 9);
    return a + k;
  endfunction
  int r;
  assign r = bump(x);
endinterface
module dut (input int x, output int y);
  calc_if c (.x(x));
  assign y = c.r;
endmodule
