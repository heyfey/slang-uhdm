module top (output logic [63:0] o);
  function automatic longint f(longint v);
    return (v == 1) ? 5000000000 : 2;
  endfunction
  assign o = f(1);
endmodule
