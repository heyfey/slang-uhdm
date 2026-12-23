module sub #(parameter int P = 1)(output int y);
  assign y = P;
endmodule
module dut(output int y);
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  sub #(.P(f(2))) u(y);
endmodule
