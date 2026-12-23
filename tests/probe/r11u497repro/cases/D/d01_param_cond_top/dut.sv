module dut #(parameter int P = 1)(output int y);
  function automatic int f(int x);
    int t;
    if (P > 2) t = 1;
    else t = 2;
    return t + x;
  endfunction
  assign y = f(1);
endmodule
