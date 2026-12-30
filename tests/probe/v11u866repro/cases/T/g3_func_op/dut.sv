module top(input logic a, input logic [3:0] v, output logic b);
  function automatic int f(input int x); return x+1; endfunction
  parameter P = f(1);
  foo u1(.x(P + 1));
endmodule
