// function-name return variable written whole, then a select
module dut(input logic [2:0] o, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] i);
    f = '0;
    f[i] = '1;
  endfunction
  assign y = f(o);
endmodule
