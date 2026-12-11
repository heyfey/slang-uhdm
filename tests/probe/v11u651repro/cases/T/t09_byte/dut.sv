module top(output logic [31:0] o);
  function automatic byte fw(byte f);
    return f + 15;
  endfunction
  localparam byte P = fw(1);
  assign o = P;
endmodule
