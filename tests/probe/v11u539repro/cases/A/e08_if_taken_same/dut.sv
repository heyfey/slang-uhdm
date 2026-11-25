// an unmodelled if whose taken arm stores the same value
module dut (output [31:0] y);
  function int f(input int d);
    int t;
    t = 4;
    if (d == 1) t = 4;
    return t;
  endfunction
  assign y = f(1);
endmodule
