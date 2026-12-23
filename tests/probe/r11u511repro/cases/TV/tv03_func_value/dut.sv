// § taggedValueScopedName511 (inside a function: the prefix carries the function scope)
module top(input logic [7:0] d, output logic [8:0] o);
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u_t;
  function automatic u_t f(logic [7:0] x);
    return tagged b x;
  endfunction
  assign o = f(d);
endmodule
