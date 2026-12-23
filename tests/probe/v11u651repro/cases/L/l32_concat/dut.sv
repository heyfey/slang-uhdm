module top(output logic [63:0] o);
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  localparam int unsigned P = fw(1);
  assign o = {P, P};
endmodule
