module dut;
  function automatic bit [3:0] f(int n);
    return {2'b10, n[1:0]};
  endfunction
  if (1) begin : g
    localparam bit [3:0] L = f(1);
  end
endmodule
