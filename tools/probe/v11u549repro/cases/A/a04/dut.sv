// concatenation Lhs of '1
module dut(input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [3:0] b, c;
    {b, c} = '1;
    return {b, c} ^ i;
  endfunction
  assign y = f(s);
endmodule
