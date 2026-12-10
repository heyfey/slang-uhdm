module dut;
  function automatic int f(int n);
    return n > 1 ? 5 : 6;
  endfunction
  if (1) begin : g
    localparam int L = f(1);
  end
endmodule
