module top (output logic [31:0] o0, o1);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  assign o0 = f(1);
  assign o1 = f(1);
endmodule
