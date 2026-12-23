package P;
  function automatic integer g(input integer i);
    g = i != 0 ? 3 * g(i - 1) : 7;
  endfunction
  localparam Z = g(2);
endpackage
module top(output integer o);
  assign o = P::Z;
endmodule
