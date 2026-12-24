module top (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 8'hff : 8'h0;
  endfunction
  assign o = f(1);
endmodule
