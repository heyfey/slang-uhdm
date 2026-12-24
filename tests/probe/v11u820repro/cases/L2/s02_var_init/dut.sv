module top (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  logic [31:0] q = f(1);
  assign o = q;
endmodule
