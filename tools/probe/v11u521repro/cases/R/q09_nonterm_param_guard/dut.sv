module dut(output [31:0] y);
  function automatic integer f(input integer n);
    integer t;
    if (n > 1000) t = 1;
    else t = f(n + 1);
    return t;
  endfunction
  assign y = f(0);
endmodule
