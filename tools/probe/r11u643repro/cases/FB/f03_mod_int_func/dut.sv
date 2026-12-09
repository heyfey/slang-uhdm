module dut (output logic y);
  function automatic bit is_two(int n);
    return n == 2;
  endfunction
  localparam int L = is_two(1);
  assign y = L;
endmodule
