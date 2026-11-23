module dut(output logic [15:0] y);
  function automatic logic [3:0] f(input int x);
    f = x + 1;
  endfunction
  localparam P = f(3);
  assign y = P;
endmodule
