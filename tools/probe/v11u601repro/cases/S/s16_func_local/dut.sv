module dut(output int y);
  typedef struct { int a; int b; int c; } t;
  function automatic int f();
    t s = '{1, 2, 3};
    return s.b;
  endfunction
  assign y = f();
endmodule
