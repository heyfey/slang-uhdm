module top (output logic [31:0] o [2]);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  assign o[0] = f(1);
  assign o[1] = f(1);
endmodule
