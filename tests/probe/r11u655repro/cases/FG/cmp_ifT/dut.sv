module dut;
  function automatic bit f(int n);
    return n == 2;
  endfunction
  if (1) begin : g
    localparam bit L = f(1);
  end
endmodule
