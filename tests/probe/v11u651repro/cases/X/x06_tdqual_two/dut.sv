package pk;
  typedef int unsigned w_t;
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
endpackage
module top(output logic [31:0] o, output logic [31:0] q);
  localparam pk::w_t P = pk::fw(1);
  assign o = P;
  assign q = P;
endmodule
