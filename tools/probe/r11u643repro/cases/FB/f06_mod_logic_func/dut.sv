module dut (output logic y);
  function automatic logic is_two(int n);
    return n == 2;
  endfunction
  localparam logic L = is_two(1);
  assign y = L;
endmodule
