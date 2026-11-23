module dut(output logic [3:0] y);
  function automatic logic signed [3:0] f(input int x);
    f = x - 1;
  endfunction
  localparam P = f(0);
  assign y = P;
endmodule
