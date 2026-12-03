module top(output int y);
  typedef struct { int a, b; } S;
  function automatic int f(input int n);
    S s;
    s = '{2{n}};
    return s.a + s.b;
  endfunction
  assign y = f(3);
endmodule
