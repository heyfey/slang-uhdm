module top (output logic [31:0] o);
  localparam int LP = 1;
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  assign o = f(LP);
endmodule
