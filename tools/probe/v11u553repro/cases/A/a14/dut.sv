// 64-bit local
module dut (output logic [63:0] y);
  function automatic logic [63:0] f(logic [7:0] g);
    logic [63:0] d;
    d = 64'h0;
    d[63:56] = g;
    d[0] = 1'b1;
    return d;
  endfunction
  assign y = f(8'hA5);
endmodule
