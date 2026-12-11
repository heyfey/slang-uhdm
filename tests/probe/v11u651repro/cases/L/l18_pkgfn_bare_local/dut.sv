package pk;
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
endpackage
module top(output logic [31:0] o);
  import pk::*;
  localparam int unsigned P = fw(1);
  assign o = P;
endmodule
