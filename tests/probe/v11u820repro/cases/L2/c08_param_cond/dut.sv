module top (output logic [31:0] o);
  localparam int P = 1;
  function automatic integer f(integer v);
    return (v == P) ? 1 : 2;
  endfunction
  assign o = f(1);
endmodule
