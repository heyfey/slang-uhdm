module dut;
  function automatic bit [3:0] f(int n);
    return {2'b10, n[1:0]};
  endfunction
  localparam bit [3:0] L = f(1);
endmodule
