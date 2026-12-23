package pk;
  typedef int unsigned w_t;
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
endpackage
module top import pk::*; (output logic [31:0] o);
  localparam int unsigned P = fw(1);
  assign o = P;
endmodule
