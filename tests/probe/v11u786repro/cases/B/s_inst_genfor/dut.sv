module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn -= 2; return nn;
  endfunction
  assign o = f(3);
endmodule
module top(output logic [31:0] t [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    m u(.o(t[i]));
  end
endmodule
