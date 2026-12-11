module top(output logic [31:0] o);
  function automatic int unsigned fw(int unsigned f);
    return 16;
  endfunction
  localparam int unsigned P = fw(1);
  assign o = P;
endmodule
