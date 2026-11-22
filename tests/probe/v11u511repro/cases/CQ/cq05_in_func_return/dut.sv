module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  function automatic logic [7:0] f(u t);
    return t matches tagged b .w ? w : 8'd0;
  endfunction
  u x; logic [7:0] y;
  always_comb y = f(x);
endmodule
