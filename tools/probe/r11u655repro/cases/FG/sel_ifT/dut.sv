module dut;
  function automatic bit [1:0] f(int n);
    return n[1:0];
  endfunction
  if (1) begin : g
    localparam bit [1:0] L = f(1);
  end
endmodule
