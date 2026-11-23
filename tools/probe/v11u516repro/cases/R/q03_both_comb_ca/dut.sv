module dut(input logic [7:0] a, output logic [7:0] y, z);
  function automatic logic [7:0] f(input logic [7:0] m);
    return '1;
  endfunction
  always_comb y = f(a);
  assign z = f(8'h1);
endmodule
