module dut;
  function automatic logic f(int n);
    return n < 2;
  endfunction
  if (1) begin : g
    localparam logic L = f(1);
  end
endmodule
