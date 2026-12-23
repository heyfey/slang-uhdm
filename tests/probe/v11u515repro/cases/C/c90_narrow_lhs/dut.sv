module dut(output logic [3:0] y);
  function automatic logic [7:0] f(input int x);
    f = x + 20;
  endfunction
  localparam P = f(3);
  assign y = P;
endmodule
