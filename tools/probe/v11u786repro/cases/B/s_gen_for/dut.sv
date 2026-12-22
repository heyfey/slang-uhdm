module m(output logic [31:0] o [3]);
  function automatic int f(int a);
    int nn; nn = 6; nn -= 2; return nn;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = f(3);
  end
endmodule
