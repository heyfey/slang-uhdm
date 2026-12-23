package pk;
  function automatic int f(input int n);
    int r;
    r = $clog2(n);
    return r;
  endfunction
  parameter int P = f(8);
endpackage
module top import pk::*; #(parameter int M = f(8)) (output logic [31:0] o);
  assign o = P + M;
endmodule
