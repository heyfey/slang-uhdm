module top (output logic [31:0] o);
  function automatic integer vb(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
  assign o = vb(1);
endmodule
