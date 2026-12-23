module top(output logic [31:0] o);
  function automatic longint fw(longint f);
    return f + 15;
  endfunction
  localparam longint P = fw(1);
  assign o = P;
endmodule
