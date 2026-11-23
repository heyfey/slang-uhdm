module dut(output logic [7:0] y);
  function automatic logic [7:0] f(input int x);
    logic [3:0] t;
    t = x + 1;
    return t;
  endfunction
  localparam P = f(3);
  assign y = P;
endmodule
