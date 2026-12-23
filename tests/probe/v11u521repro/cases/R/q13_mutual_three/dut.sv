module dut(output [31:0] y);
  function automatic integer a(input integer n);
    integer t;
    if (n <= 0) t = 1; else t = b(n - 1);
    return t;
  endfunction
  function automatic integer b(input integer n);
    integer t;
    if (n <= 0) t = 2; else t = c(n - 1);
    return t;
  endfunction
  function automatic integer c(input integer n);
    integer t;
    if (n <= 0) t = 3; else t = a(n - 1);
    return t;
  endfunction
  assign y = a(7);
endmodule
