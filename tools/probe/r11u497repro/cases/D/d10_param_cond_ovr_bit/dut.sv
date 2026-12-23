module sub #(parameter bit PD = 0)(output int y);
  function automatic int f(int x);
    int t;
    if (PD) t = 1;
    else t = 2;
    return t + x;
  endfunction
  assign y = f(1);
endmodule
module dut(output int y);
  sub #(.PD(1)) u(y);
endmodule
