module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  function automatic logic [3:0] g(u t, logic c);
    if (t matches tagged a .v &&& c) return v;
    return 4'd0;
  endfunction
  u x; logic [3:0] y; logic c;
  assign y = g(x, c);
endmodule
