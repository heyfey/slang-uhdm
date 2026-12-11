package pk;
  function automatic int unsigned fw(int unsigned f);
    return 16;
  endfunction
endpackage
module top(output logic [31:0] o);
  assign o = pk::fw(1);
endmodule
