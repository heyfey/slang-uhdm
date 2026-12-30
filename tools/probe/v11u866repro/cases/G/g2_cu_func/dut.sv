module top(input logic a, output logic b);
  function automatic int f(input int x); return x+1; endfunction
  parameter P = f(2);
  foo u1(.x(P));
endmodule
