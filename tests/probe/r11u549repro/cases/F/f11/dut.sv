// if arm under a constant parameter condition, runtime argument
module dut #(parameter int P = 1) (input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    b = i;
    if (P == 1) b = '1;
    return b;
  endfunction
  assign y = f(s);
endmodule
