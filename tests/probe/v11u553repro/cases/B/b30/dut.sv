module dut (output logic signed [7:0] y);
  function automatic logic signed [7:0] f(logic [3:0] g);
    logic signed [7:0] d;
    d[7:4] = g;
    d[3:0] = 4'b0000;
    return d;
  endfunction
  assign y = f(4'b1001);
endmodule
