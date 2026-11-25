package P;
  function automatic integer g(input integer i);
    g = i == 0 ? 1 : 2;
  endfunction
  localparam Z = g(0);
endpackage
module top(output integer o);
  assign o = P::Z;
endmodule
