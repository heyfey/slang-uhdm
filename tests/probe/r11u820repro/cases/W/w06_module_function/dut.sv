module top (output logic [31:0] o);
  function automatic integer vbits(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
  assign o = vbits(1);
endmodule
