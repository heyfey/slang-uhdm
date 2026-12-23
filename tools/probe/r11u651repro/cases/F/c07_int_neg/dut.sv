package pk;
  function automatic int fw(int f);
    return f - 17;
  endfunction
endpackage
module top(output logic [31:0] o);
  localparam int P = pk::fw(1);
  assign o = P;
endmodule
