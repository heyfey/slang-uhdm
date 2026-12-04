module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] v);
    f = '0;
    f[3:0] = v[3:0];
  endfunction
  assign y = f(s);
endmodule
