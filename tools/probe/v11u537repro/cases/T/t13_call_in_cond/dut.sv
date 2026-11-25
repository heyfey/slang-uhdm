package P;
  function automatic integer c(input integer x);
    c = x;
  endfunction
  function automatic integer g(input integer i);
    g = c(i) == 0 ? 1 : 2 * g(i - 1);
  endfunction
  localparam Z = g(2);
endpackage
module top(output integer o);
  assign o = P::Z;
endmodule
