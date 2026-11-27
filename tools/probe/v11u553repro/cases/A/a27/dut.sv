// formal written by a select and returned
module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] g);
    g[0] = 1'b0;
    return g;
  endfunction
  assign y = f(4'b1111);
endmodule
