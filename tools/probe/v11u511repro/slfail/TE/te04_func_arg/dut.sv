module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  function automatic logic is_a(u t); return t matches tagged a .*; endfunction
  logic r; logic [3:0] d;
  initial r = is_a(tagged a d);
endmodule
