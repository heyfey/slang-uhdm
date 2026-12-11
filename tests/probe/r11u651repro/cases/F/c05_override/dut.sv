package pk;
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
endpackage
module sub #(parameter int unsigned P = pk::fw(1)) (output logic [31:0] o);
  assign o = P;
endmodule
module top(output logic [31:0] o);
  sub #(.P(3)) s(o);
endmodule
