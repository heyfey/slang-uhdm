module child(input [3:0] i, output [3:0] o); assign o = i; endmodule
module dut(input wire [3:0] inp, input wire [3:0] a, input wire [3:0] b, output wire [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  child c(.i(flip(flip(4'd3))), .o(o));
endmodule
