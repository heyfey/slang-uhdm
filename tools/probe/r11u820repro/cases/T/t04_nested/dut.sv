module top (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : (v == 2) ? 2 : 3;
  endfunction
  assign o = f(2);
endmodule
