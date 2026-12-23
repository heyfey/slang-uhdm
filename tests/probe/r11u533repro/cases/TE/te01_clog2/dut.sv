module top(output int o);
  function automatic integer vbits(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
  localparam R1 = vbits(30);
  localparam R2 = vbits(1);
  assign o = R1 + R2;
endmodule
