package pk;
  function automatic int f(input int n);
    return $clog2(n);
  endfunction
  parameter int P = f(5);
endpackage
module top import pk::*; #(parameter int M = f(5)) (output logic [31:0] o);
  assign o = P + M;
endmodule
