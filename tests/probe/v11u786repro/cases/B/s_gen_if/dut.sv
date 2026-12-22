module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn *= 2; return nn;
  endfunction
  if (1) begin : g
    assign o = f(3);
  end
endmodule
