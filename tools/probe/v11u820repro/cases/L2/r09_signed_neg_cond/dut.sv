module top (output logic [31:0] o);
  function automatic int f(int v);
    return (v < 0) ? 1 : 2;
  endfunction
  assign o = f(-1);
endmodule
