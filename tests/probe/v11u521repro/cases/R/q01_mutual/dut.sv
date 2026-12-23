module dut(output [31:0] y);
  function automatic integer od(input integer n);
    integer t;
    if (n == 0) t = 0;
    else t = ev(n - 1);
    return t;
  endfunction
  function automatic integer ev(input integer n);
    integer t;
    if (n == 0) t = 1;
    else t = od(n - 1);
    return t;
  endfunction
  assign y = ev(4);
endmodule
