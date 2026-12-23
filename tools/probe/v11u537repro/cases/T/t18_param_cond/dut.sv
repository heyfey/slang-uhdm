package P;
  localparam bit M = 1;
  function automatic integer g(input integer i);
    g = M ? i + 1 : 4;
  endfunction
  localparam Z = g(4);
endpackage
module top(output integer o);
  assign o = P::Z;
endmodule
