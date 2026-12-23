// if (1) arm, first statement
module dut(input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    if (1) b = '1;
    return b | i;
  endfunction
  assign y = f(s);
endmodule
