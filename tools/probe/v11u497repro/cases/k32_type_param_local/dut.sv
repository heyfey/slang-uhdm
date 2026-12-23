module sub #(parameter type T = logic [3:0]) (input int a, output int y);
  function automatic int f(int x);
    T t;
    t = 3;
    return t + x;
  endfunction
  assign y = f(a);
endmodule
module dut(input int a, output int y1, output int y2);
  sub u1(.a(a), .y(y1));
  sub #(.T(logic [7:0])) u2(.a(a), .y(y2));
endmodule
