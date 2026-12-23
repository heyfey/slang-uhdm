package pk;
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  parameter int unsigned PP = fw(1);
endpackage
module sub import pk::*; (output logic [31:0] o);
  assign o = PP;
endmodule
module top(output logic [31:0] o, output logic [31:0] q);
  sub a (.o(o));
  sub b (.o(q));
endmodule
