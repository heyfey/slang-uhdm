module dut;
  function automatic logic f(int n);
    return n < 2;
  endfunction
  for (genvar i = 0; i < 2; ++i) begin : g
    localparam L = f(i);
  end
endmodule
