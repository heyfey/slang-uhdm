module top(output logic [31:0] o);
  function automatic int unsigned fw(int unsigned f = 4, int unsigned g = 2);
    return f + g;
  endfunction
  localparam int unsigned P = fw();
  assign o = P;
endmodule
