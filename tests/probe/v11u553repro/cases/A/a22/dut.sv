// select write under an if on a formal
module dut (output logic [3:0] y, output logic [3:0] z);
  function automatic logic [3:0] f(logic [3:0] g, logic s);
    logic [3:0] d;
    d = g;
    if (s)
      d[3] = 1'b0;
    else
      d[0] = 1'b1;
    return d;
  endfunction
  assign y = f(4'b1000, 1'b1);
  assign z = f(4'b1000, 1'b0);
endmodule
