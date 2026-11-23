module dut(output logic [7:0] y);
  function automatic logic [3:0] f(input int x);
    f = x + 1;
  endfunction
  localparam P = f(3);
  assign y[3:0] = P;
  assign y[7:4] = 0;
endmodule
