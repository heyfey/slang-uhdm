module top (output logic [31:0] o);
  function automatic integer f(integer v = 1);
    return (v == 1) ? 1 : 2;
  endfunction
  assign o = f();
endmodule
