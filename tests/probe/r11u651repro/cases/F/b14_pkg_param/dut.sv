package pk;
  function automatic int unsigned fw(int unsigned f);
    return 16;
  endfunction
endpackage
module top #(parameter int unsigned P = pk::fw(1)) (output logic [31:0] o);
  assign o = P;
endmodule
