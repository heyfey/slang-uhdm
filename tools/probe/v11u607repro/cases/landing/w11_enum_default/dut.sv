module dut (input int x, output int y);
  typedef enum int { RED = 1, BLUE = 2 } color_t;
  function automatic int paint(int a, color_t c = BLUE);
    return a + c;
  endfunction
  assign y = paint(x);
endmodule
