module dut(output logic [7:0] y);
  function automatic real f(input int x);
    f = x + 0.5;
  endfunction
  localparam P = f(3);
  assign y = P;
endmodule
