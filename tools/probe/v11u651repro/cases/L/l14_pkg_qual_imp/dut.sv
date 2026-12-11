package pk;
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  parameter int unsigned PP = fw(1);
  parameter logic [7:0] PV = fw(2);
  typedef int unsigned w_t;
  parameter w_t PT = fw(3);
endpackage
module top(output logic [31:0] o);
  import pk::*;
  assign o = pk::PP;
endmodule
