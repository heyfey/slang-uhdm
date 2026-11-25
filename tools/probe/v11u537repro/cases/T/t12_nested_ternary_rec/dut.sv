package P;
  function automatic integer g(input integer i);
    g = i == 0 ? 1 : (i == 1 ? 2 : 3 * g(i - 1));
  endfunction
  localparam Z = g(3);
endpackage
module top(output integer o);
  assign o = P::Z;
endmodule
