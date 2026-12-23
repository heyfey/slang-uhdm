package pk;
  typedef int unsigned w_t;
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
endpackage
module sub import pk::*; (output logic [31:0] o);
  localparam w_t P = fw('h1);
  assign o = P;
endmodule
module top(output logic [31:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u (.o(o[i]));
  end
endmodule
