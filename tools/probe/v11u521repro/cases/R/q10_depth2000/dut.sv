module dut(output [31:0] y);
  function automatic integer sum(input integer n);
    integer t;
    if (n == 0) t = 0;
    else t = n + sum(n - 1);
    return t;
  endfunction
  assign y = sum(2000);
endmodule
