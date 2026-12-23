// concatenation Lhs of '0, whole variables of different widths
module dut(input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [2:0] b;
    logic [4:0] c;
    {b, c} = '0;
    return {b, c} | i;
  endfunction
  assign y = f(s);
endmodule
