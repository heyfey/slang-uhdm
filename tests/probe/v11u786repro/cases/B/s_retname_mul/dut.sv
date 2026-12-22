module m(output logic [31:0] o);
  function automatic int f(int a);
    f = 6; f *= a;
  endfunction
  assign o = f(3);
endmodule
