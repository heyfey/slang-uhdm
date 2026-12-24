module top (output logic [31:0] o);
  function automatic real f(int v);
    return (v == 1) ? 1.5 : 2.5;
  endfunction
  assign o = f(1);
endmodule
