module dut;
  function automatic bit [1:0] f(int n);
    return n[1:0];
  endfunction
  for (genvar i = 0; i < 2; ++i) begin : g
    localparam bit [1:0] L = f(i);
  end
endmodule
