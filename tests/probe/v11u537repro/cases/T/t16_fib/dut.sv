package P;
  function automatic integer f(input integer n);
    f = n < 2 ? n : f(n - 1) + f(n - 2);
  endfunction
  localparam Z = f(5);
endpackage
module top(output integer o);
  assign o = P::Z;
endmodule
