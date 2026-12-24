module top (output logic [31:0] o);
  localparam int P = 7;
  function automatic integer f(integer v);
    return (v == 1) ? P : 2;
  endfunction
  assign o = f(1);
endmodule
