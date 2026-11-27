// concatenation Lhs of selects
module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d = 4'h0;
    {d[3], d[0]} = g[1:0];
    return d;
  endfunction
  assign y = f(4'b0010);
endmodule
