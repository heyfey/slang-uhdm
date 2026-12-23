package pk;
  function automatic logic [7:0] fw(int unsigned f);
    return 16;
  endfunction
endpackage
module top(output logic [31:0] o);
  localparam int unsigned P = pk::fw(1);
  assign o = P;
endmodule
