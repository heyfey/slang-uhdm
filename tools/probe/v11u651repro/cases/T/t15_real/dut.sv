module top(output logic [31:0] o);
  function automatic real fw(real f);
    return f + 1.5;
  endfunction
  localparam real P = fw(1.0);
  assign o = P;
endmodule
