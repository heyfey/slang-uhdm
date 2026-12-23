module dut(output [31:0] y, output [31:0] z);
  function automatic integer sum(input integer n);
    integer t;
    if (n == 0) t = 0;
    else t = n + sum(n - 1);
    return t;
  endfunction
  function automatic integer g(input integer n);
    integer t;
    t = 5;
    return t + n;
  endfunction
  assign y = sum(70);
  assign z = g(1);
endmodule
