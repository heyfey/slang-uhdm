module dut (input logic [7:0] a, output logic [7:0] y, z);
  function automatic logic [7:0] f(input logic [7:0] x, input int k = 3);
    return x + k;
  endfunction
  task automatic t(input logic [7:0] x, output logic [7:0] r, input int k = 'd2);
    r = x - k;
  endtask
  assign y = f(a);
  always_comb t(a, z);
endmodule
