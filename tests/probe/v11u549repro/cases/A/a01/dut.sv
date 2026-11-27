// '1 in an if arm under a parameter condition that is the FIRST statement (run reaches it)
module dut #(parameter int P = 1) (input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    if (P == 1) b = '1;
    else b = '0;
    return b ^ i;
  endfunction
  assign y = f(s);
endmodule
