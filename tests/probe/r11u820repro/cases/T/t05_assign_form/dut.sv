module top (output logic [31:0] o);
  function automatic integer f(integer v);
    f = (v == 1) ? 1 : 2;
  endfunction
  assign o = f(4);
endmodule
