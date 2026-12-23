module a03_sub #(parameter int W = 6) ();
  function automatic int half(input int x); return x / 2; endfunction
  logic [7:0] a [half(W)];
  logic [7:0] b [half(8)];
  wire  [7:0] c [half(W)];
endmodule
module a03_func_call ();
  a03_sub u0 ();
  a03_sub #(.W(10)) u1 ();
endmodule
