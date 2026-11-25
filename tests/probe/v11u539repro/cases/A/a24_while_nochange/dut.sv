// while loop that never runs, int return of a local
module dut (output [31:0] y);
  function int f(input int d);
    int t;
    t = 6;
    while (t < 0) t = t + 1;
    return t;
  endfunction
  assign y = f(1);
endmodule
