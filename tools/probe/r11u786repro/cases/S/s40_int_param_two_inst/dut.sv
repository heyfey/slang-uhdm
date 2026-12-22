// pass 786 grid S: s15 in a child instantiated twice, once with the default and once overridden by `4`
module sub #(parameter int P = 6) (output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  assign o = f(P);
endmodule
module m(output logic [31:0] o1, output logic [31:0] o2);
  sub u1 (.o(o1));
  sub #(.P(4)) u2 (.o(o2));
endmodule
