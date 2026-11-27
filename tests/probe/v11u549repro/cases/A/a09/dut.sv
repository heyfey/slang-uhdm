// select Lhs in a function called from always_comb
module dut(input logic [2:0] o, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] i);
    logic [7:0] b;
    b = '0;
    b[i] = '1;
    return b;
  endfunction
  always_comb y = f(o);
endmodule
