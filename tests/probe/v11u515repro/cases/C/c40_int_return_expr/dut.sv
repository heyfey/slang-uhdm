module dut(output logic [7:0] y);
  function automatic int f(input int x);
    return x * 2;
  endfunction
  localparam P = f(3);
  assign y = P;
endmodule
