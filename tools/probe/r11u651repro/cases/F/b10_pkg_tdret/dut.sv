package pk;
  typedef logic [31:0] w_t;
  function automatic w_t fw(int unsigned f);
    return 16;
  endfunction
endpackage
module top(output logic [31:0] o);
  localparam int unsigned P = pk::fw(1);
  assign o = P;
endmodule
