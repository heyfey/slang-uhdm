package P;
  localparam Y = 2;
  function automatic integer g(input integer i);
    g = i == 0 ? 1 : Y * g(i - 1);
  endfunction
  localparam Z = g(4);
  localparam W = g(0);
endpackage
module top(output integer o, output integer p);
  assign o = P::Z;
  assign p = P::W;
endmodule
