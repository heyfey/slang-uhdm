module dut(input logic a, output logic y);
  function automatic logic f(input logic x);
    logic matched = 1'b0;
    for (int r = 0; r < 2; r++) matched = matched | x;
    return matched;
  endfunction
  assign y = f(a);
endmodule
