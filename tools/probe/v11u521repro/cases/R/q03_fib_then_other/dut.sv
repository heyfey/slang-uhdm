module dut(output [31:0] y, output [31:0] z);
  function automatic integer fib(input integer n);
    integer t;
    if (n < 2) t = 1;
    else t = fib(n - 1) + fib(n - 2);
    return t;
  endfunction
  function automatic integer g(input integer n);
    integer t;
    t = 5;
    return t + n;
  endfunction
  assign y = fib(24);
  assign z = g(1);
endmodule
