module dut(output logic [99:0] y);
  function automatic logic [99:0] f(int x);
    logic [99:0] t;
    t = 100'hF_0000_0000_0000_0000_0000_0001;
    return t;
  endfunction
  assign y = f(1);
endmodule
