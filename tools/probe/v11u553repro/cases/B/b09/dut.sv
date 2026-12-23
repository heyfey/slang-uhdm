module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic g);
    logic [3:0] d = 4'b1010;
    d[0] = g;
    return d;
  endfunction
  assign y = f(1'b1);
endmodule
