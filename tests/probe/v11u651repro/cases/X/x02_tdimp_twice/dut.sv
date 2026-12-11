package pk;
  typedef int unsigned w_t;
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
endpackage
module sub import pk::*; (output logic [31:0] o);
  localparam w_t P = fw(1);
  assign o = P;
endmodule
module top(output logic [31:0] o, output logic [31:0] q);
  sub a (.o(o));
  sub b (.o(q));
endmodule
