module dut;
  function automatic bit f(int n);
    return n == 2;
  endfunction
  for (genvar i = 0; i < 2; ++i) begin : g
    localparam bit L = f(i);
  end
endmodule
