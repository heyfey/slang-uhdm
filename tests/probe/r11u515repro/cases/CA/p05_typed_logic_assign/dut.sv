module dut(output logic [7:0] y);
  function automatic logic [7:0] f(input int x);
    f = x + 1;
  endfunction
  localparam logic [7:0] P = f(3);
  assign y = P;
endmodule
