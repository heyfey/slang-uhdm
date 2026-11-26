package pk; parameter [3:0] P = 4'd6; endpackage
module dut(input wire [3:0] a, output wire [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  assign o = flip(flip(pk::P));
endmodule
