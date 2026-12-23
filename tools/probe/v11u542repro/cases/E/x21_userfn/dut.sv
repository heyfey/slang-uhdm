module dut (input logic [4:0] a, output logic [4:0] b);
  function automatic int g(int x); return x + 1; endfunction
  logic [g(3):0] w;
  assign w = a;
  assign b = w;
endmodule
