// pass 786 grid L: `+=` on the function's name (the return variable)
module m(output logic [31:0] o);
  function automatic int f(int a);
    f = a; f += 1;
  endfunction
  assign o = f(3);
endmodule
