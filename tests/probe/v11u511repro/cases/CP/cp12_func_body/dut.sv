module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x; logic y;
  function automatic logic f(u t);
    return t matches tagged a 4'd3 ? 1'b1 : 1'b0;
  endfunction
  assign y = f(x);
endmodule
