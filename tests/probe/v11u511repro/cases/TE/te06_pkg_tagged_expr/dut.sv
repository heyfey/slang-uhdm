package pk;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  function automatic u mk(logic [7:0] d); return tagged b d; endfunction
endpackage
module top;
  pk::u x; logic [7:0] d;
  initial x = pk::mk(d);
endmodule
