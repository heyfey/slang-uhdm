module dut(output logic [7:0] y);
  function automatic logic [5:0] f(input int x);
    f = x;
    if (x > 2) return x + 2;
  endfunction
  localparam P = f(3);
  assign y = P;
endmodule
