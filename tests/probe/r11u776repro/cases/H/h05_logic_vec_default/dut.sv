package p;
  function automatic logic [7:0] f (logic [7:0] a, logic [7:0] b = 8'h11); return a ^ b; endfunction
  function automatic logic [7:0] c (logic [7:0] x); return f(x); endfunction
endpackage
module top; logic [7:0] r; initial r = p::c(8'h1); endmodule
