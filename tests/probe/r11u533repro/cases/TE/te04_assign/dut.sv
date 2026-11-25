module top(output int o);
  function integer vb(input integer value);
    vb = (value == 1) ? 1 : $clog2(value);
  endfunction
  localparam A = vb(17);
  assign o = A;
endmodule
