module sub #(parameter int P = 1)(output int y);
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  assign y = f(P);
endmodule
module dut(output int y1, output int y2);
  sub #(.P(2)) u1(y1);
  sub #(.P(3)) u2(y2);
endmodule
