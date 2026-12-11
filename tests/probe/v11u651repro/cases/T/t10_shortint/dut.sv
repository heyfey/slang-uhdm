module top(output logic [31:0] o);
  function automatic shortint fw(shortint f);
    return f + 15;
  endfunction
  localparam shortint P = fw(1);
  assign o = P;
endmodule
