module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    f = '0;
    f[off+:2] = 2'b11;
    f = 8'd7;
  endfunction
  assign y = f(a);
endmodule
