module dut (input logic [3:0] a, b, output logic [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  assign o = flip(flip(a ^ b));
endmodule
