module top(output logic [31:0] o);
  function automatic integer fw(integer f);
    return f + 15;
  endfunction
  localparam integer P = fw(1);
  assign o = P;
endmodule
