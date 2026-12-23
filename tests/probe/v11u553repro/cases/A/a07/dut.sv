// loop writing bits
module dut (output logic [3:0] y);
  function automatic logic [3:0] rev(logic [3:0] g);
    logic [3:0] d;
    for (int i = 0; i < 4; i++)
      d[i] = g[3-i];
    return d;
  endfunction
  assign y = rev(4'b1100);
endmodule
