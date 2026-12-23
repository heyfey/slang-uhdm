module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] m);
    return '0;
  endfunction
  always_comb y = f(a);
endmodule
