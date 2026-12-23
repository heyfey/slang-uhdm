module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  function automatic u f(logic [7:0] w); u r; r = tagged b w; return r; endfunction
  u x; logic [7:0] d;
  assign x = f(d);
endmodule
