module dut(input logic [7:0] a, output logic [31:0] o, output logic signed [31:0] q);
  assign o = f(a);
  assign q = g(a);
  function automatic int f(logic [7:0] address);
    return 1'b1;
  endfunction
  function automatic int g(logic [7:0] address);
    return 1'b1;
  endfunction
endmodule
