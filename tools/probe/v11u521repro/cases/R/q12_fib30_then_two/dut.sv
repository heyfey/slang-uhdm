module dut(output [31:0] y, output [31:0] z, output [31:0] w);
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
  assign z = g(1);
  assign y = fib(30);
  assign w = g(2) + fib(20);
endmodule
