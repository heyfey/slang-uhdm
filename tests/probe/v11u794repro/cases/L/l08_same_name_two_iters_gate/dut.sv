module top(input i0, input i1);
  for (genvar k = 0; k < 3; k++) begin : g
    and a1(t, i0, i1);
    or o1(u, t, i0);
  end
endmodule
