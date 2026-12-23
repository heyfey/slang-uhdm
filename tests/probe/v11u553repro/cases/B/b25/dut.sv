module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic g);
    logic [3:0] d;
    d[3:2] = 2'bx1;
    d[1:0] = {g, g};
    return d;
  endfunction
  assign y = f(1'b1);
endmodule
