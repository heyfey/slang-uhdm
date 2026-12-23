module dut(output [31:0] y);
  function automatic int f;
    input int k;
    int a, b;
    begin a = 1; b = 2; f = b; end
  endfunction
  localparam int P = f(0);
endmodule
