// § unitPortDimBind580 — control outside the law
parameter int N = 4;
module top(input logic [3:0] x, output logic [3:0] b);
  function automatic logic [N-1:0] f(input logic [3:0] v);
    return v;
  endfunction
  assign b = f(x);
endmodule
