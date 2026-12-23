module dut (output logic y);
  function automatic bit is_two(int n);
    return n == 2;
  endfunction
  localparam bit L = is_two(2);
  assign y = L;
endmodule
