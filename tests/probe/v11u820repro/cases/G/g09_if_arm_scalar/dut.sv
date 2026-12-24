module top (output logic [31:0] o);
  function automatic integer f(integer v);
    if (v == 1) return 1;
    else return 2;
  endfunction
  assign o = f(1);
endmodule
