module dut (output logic [3:0] y);
  function automatic bit [3:0] f(int n);
    return n + 2;
  endfunction
  localparam bit [3:0] L = f(1);
  assign y = L;
endmodule
