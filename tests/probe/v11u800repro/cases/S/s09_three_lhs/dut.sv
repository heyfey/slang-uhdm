module dut(input logic [7:0] a, output logic [31:0] o, output logic signed [31:0] q, output int r);
  assign q = f(a);
  assign r = f(a);
  assign o = f(a);
  function automatic int f(logic [7:0] address);
    return 1'b1;
  endfunction
endmodule
