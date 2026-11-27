// '1 in a for loop body with a constant bound, select Lhs with the loop index
module dut(input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    b = '0;
    for (int j = 0; j < 4; j++) b[j] = '1;
    return b ^ i;
  endfunction
  assign y = f(s);
endmodule
