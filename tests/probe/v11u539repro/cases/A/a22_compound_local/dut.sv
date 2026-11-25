// compound assignment on a local read by the return
module dut (output [31:0] y);
  function int f(input int d);
    int t;
    t = 1;
    t += 4;
    return t;
  endfunction
  assign y = f(1);
endmodule
