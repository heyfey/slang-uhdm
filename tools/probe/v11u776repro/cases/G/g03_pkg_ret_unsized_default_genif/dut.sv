package p;
  function automatic logic [3:0] f (int x, logic [3:0] y = 3); return x + y; endfunction
  function automatic int c (int x); return f(x); endfunction
endpackage
module top(input int a, output int z);
  if (1) begin : g
    assign z = a;
  end
endmodule
