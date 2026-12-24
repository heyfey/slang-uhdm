module top (output logic [31:0] o);
  function automatic integer f(logic [99:0] v);
    return (v[0]) ? 1 : 2;
  endfunction
  assign o = f(1);
endmodule
