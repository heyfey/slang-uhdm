module dut;
  function automatic bit [3:0] f(int n);
    return {2'b10, n[1:0]};
  endfunction
  for (genvar i = 0; i < 2; ++i) begin : g
    localparam L = f(i);
  end
endmodule
