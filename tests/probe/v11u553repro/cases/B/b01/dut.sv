module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d = g;
    d[0] = 1'b0;
    d = d + 4'd1;
    return d;
  endfunction
  assign y = f(4'b0101);
endmodule
