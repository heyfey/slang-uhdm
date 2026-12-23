package p;
  function automatic int f(int x);
    return x * 2;
  endfunction
endpackage
module m import p::*; #(parameter P = f(3)) (output logic [7:0] o);
  assign o = P;
endmodule
module top;
  logic [7:0] o1, o2;
  m #(.P(7)) u1(o1);
  m u2(o2);
endmodule
