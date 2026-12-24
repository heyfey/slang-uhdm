module top (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 1 + 1 : 2;
  endfunction
  assign o = f(1);
endmodule
