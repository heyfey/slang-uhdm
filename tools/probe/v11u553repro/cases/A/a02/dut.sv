// signed wider return, 1-bit BIN local
module dut (output logic [3:0] y);
  function automatic logic signed [3:0] f(logic g);
    logic [0:0] d;
    d[0] = g;
    return d;
  endfunction
  assign y = f(1'b1);
endmodule
