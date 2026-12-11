package pk;
  function automatic int sf(input signed b, input unsigned c);
    return b + c;
  endfunction
  task automatic st(input signed b, output signed c);
    c = b;
  endtask
endpackage
module top(input logic a, output logic [31:0] o, output logic p);
  import pk::*;
  assign o = sf(a, a) + pk::sf(a, 1'b1);
  always_comb st(a, p);
endmodule
