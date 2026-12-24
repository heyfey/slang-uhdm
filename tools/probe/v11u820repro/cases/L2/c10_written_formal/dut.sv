module top (output logic [31:0] o);
  function automatic integer f(integer v);
    v = v + 1;
    return (v == 2) ? 1 : 2;
  endfunction
  assign o = f(1);
endmodule
