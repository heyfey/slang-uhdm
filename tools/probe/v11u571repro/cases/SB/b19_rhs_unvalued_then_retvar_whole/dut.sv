module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] v);
    f = '0;
    f[0] = v[0];
    f = 8'd3;
  endfunction
  assign y = f(s);
endmodule
