module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  function automatic u mk(logic [3:0] v);
    return tagged a v;
  endfunction
  u x;
  initial x = mk(4'd2);
endmodule
