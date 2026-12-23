package P;
  function automatic integer h(input integer x);
    h = x + 1;
  endfunction
  function automatic integer g(input integer i);
    g = i == 0 ? h(1) : h(2);
  endfunction
  localparam Z = g(0);
endpackage
module top(output integer o);
  assign o = P::Z;
endmodule
