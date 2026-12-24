module top (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : -3;
  endfunction
  assign o = f(4);
endmodule
