// signed local and signed return, bit writes
module dut (output logic signed [3:0] y);
  function automatic logic signed [3:0] f(logic [3:0] g);
    logic signed [3:0] d;
    d = 4'sd0;
    d[3] = g[0];
    d[2] = g[1];
    return d;
  endfunction
  assign y = f(4'b0011);
endmodule
