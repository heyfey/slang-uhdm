package pk;
  function automatic int f(input int n);
    return n - 16;
  endfunction
  parameter int P = f(21);
endpackage
module top import pk::*; (output logic [31:0] o);
  assign o = P;
endmodule
