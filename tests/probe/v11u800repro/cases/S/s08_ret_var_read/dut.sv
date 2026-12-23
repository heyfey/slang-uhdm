module dut(input logic [7:0] a, output logic [31:0] o, output int r);
  assign o = f(a);
  function automatic int f(logic [7:0] address);
    f = 0;
    return 1'b1;
  endfunction
  initial r = f(a);
endmodule
