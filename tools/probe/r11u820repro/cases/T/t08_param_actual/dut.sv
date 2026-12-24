module top #(parameter int P = 1) (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  assign o = f(P);
endmodule
