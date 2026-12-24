module top (output logic [31:0] o);
  function automatic int unsigned f(int v);
    return (v == 1) ? 1 : 2;
  endfunction
  assign o = f(1);
endmodule
