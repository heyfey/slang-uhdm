module dut(input logic [7:0] a, output logic signed [31:0] o, output logic [31:0] r);
  assign o = f(a);
  always_comb r = f(a);
  function automatic int f(logic [7:0] address);
    return 1'b1;
  endfunction
endmodule
