// indexed part-select -: and +: writes
module dut (output logic [15:0] y);
  function automatic logic [15:0] f(logic [3:0] a, logic [3:0] b);
    logic [15:0] d;
    d = 16'h0000;
    d[15 -: 4] = a;
    d[4 +: 4] = b;
    return d;
  endfunction
  assign y = f(4'hA, 4'h5);
endmodule
