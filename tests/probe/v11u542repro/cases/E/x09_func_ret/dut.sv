module dut #(parameter int D = 8) (input logic [3:0] a, output logic [3:0] b);
  function automatic logic [$clog2(D):0] f(input logic [$clog2(D):0] x);
    return x;
  endfunction
  assign b = f(a);
endmodule
