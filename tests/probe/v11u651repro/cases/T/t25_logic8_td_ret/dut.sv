module top(output logic [31:0] o);
  typedef logic [7:0] l_t;
  function automatic l_t fw(l_t f);
    return f + 15;
  endfunction
  localparam logic [7:0] P = fw(1);
  assign o = P;
endmodule
