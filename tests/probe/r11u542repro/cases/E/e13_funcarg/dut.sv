module dut #(parameter int Depth = 8) (input logic [3:0] a, output logic [3:0] b);
  function automatic logic [$clog2(Depth):0] f(input logic [$clog2(Depth):0] x);
    f = x;
  endfunction
  assign b = f(a);
endmodule
