// part-select write of a non-zero-lsb local
module dut (output logic [7:0] y);
  function automatic logic [7:0] f(logic [3:0] g);
    logic [8:1] d;
    d = 8'h00;
    d[4:1] = g;
    return d;
  endfunction
  assign y = f(4'b1011);
endmodule
