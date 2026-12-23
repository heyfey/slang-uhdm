package pk;
  function automatic int unsigned fw(int unsigned f);
    return 16;
  endfunction
endpackage
module top(output logic [31:0] o);
  localparam int unsigned P = pk::fw(1);
  assign o = '0;
endmodule
