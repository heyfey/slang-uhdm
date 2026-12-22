module m #(parameter int P = 2)(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn -= a; return nn;
  endfunction
  assign o = f(P);
endmodule
module top(output logic [31:0] t);
  m u(.o(t));
endmodule
