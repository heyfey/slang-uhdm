module dut;
  function automatic bit [1:0] f(int n);
    return n[1:0];
  endfunction
  localparam bit [1:0] L = f(1);
endmodule
