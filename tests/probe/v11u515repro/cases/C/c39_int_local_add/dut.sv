module dut(output logic [7:0] y);
  function automatic int f(input int x);
    int t;
    t = x + 1;
    return t;
  endfunction
  localparam P = f(3);
  assign y = P;
endmodule
