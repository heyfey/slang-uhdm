module top (output logic [31:0] o);
  function automatic integer f(integer v);
    return ($bits(v) == 32) ? 1 : 2;
  endfunction
  assign o = f(1);
endmodule
