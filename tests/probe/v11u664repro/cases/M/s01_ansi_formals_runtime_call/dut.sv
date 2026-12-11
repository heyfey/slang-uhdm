module top(input logic a, output logic [31:0] o);
  function automatic int f(input signed b, input unsigned c);
    return b + c;
  endfunction
  assign o = f(a, a);
endmodule
