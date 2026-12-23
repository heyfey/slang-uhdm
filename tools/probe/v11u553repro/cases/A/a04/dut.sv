// bit (2-state) local and return
module dut (output logic [3:0] y);
  function automatic bit [3:0] f(bit [3:0] g);
    bit [3:0] d;
    d = 4'b0000;
    d[3] = g[0];
    d[1] = g[2];
    return d;
  endfunction
  assign y = f(4'b0101);
endmodule
