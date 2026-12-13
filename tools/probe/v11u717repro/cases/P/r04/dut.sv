package pk;
  function automatic int f(input int n);
    return $clog2(n);
  endfunction
  parameter int P = f(21) + 1;
endpackage
module top import pk::*; (output logic [31:0] o);
  assign o = P;
endmodule
