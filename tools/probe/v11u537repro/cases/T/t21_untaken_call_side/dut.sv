package P;
  function automatic integer h(input integer x);
    h = 9;
  endfunction
  function automatic integer g(input integer i);
    g = i == 0 ? 4 : h(i);
  endfunction
  localparam Z = g(0);
  localparam W = g(1);
endpackage
module top(output integer o, output integer p);
  assign o = P::Z;
  assign p = P::W;
endmodule
