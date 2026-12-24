module top (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v > 0 && v < 3) ? 1 : 2;
  endfunction
  assign o = f(2);
endmodule
