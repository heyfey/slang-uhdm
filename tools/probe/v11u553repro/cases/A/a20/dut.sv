// int local, bit writes, int return
module dut (output logic [31:0] y);
  function automatic int f(logic g);
    int d;
    d = 0;
    d[4] = g;
    d[0] = 1'b1;
    return d;
  endfunction
  assign y = f(1'b1);
endmodule
