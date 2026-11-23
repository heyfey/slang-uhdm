module dut(input logic [7:0] x, output logic [7:0] id);
  logic [7:0] arr [2];
  assign arr[0] = x;
  assign arr[1] = ~x;
  function [7:0] f;
    input signed [7:0] a [2];
    f = a[0] ^ a[1];
  endfunction
  always_comb id = f(arr);
endmodule
