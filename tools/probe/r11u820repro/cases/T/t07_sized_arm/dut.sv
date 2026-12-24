module top (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 4'd1 : 4'd2;
  endfunction
  assign o = f(1);
endmodule
