module top (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  localparam int Q = f(1);
  assign o = Q;
endmodule
