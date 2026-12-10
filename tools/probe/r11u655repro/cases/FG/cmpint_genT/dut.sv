module dut;
  function automatic int f(int n);
    return n == 2;
  endfunction
  for (genvar i = 0; i < 2; ++i) begin : g
    localparam int L = f(i);
  end
endmodule
