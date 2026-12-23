module sub #(parameter int W = 4)(input int a, output int y);
  function automatic int f(int x);
    logic [W-1:0] t;
    int u, v;
    t = x;
    u = t;
    v = u;
    return v;
  endfunction
  assign y = f(a);
endmodule
module dut(input int a, output int y1, y2);
  sub #(4) s1(a, y1);
  sub #(8) s2(a, y2);
endmodule
