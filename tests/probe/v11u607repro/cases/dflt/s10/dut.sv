module dut(input wire [3:0] inp, input wire [3:0] a, input wire [3:0] x, input wire [3:0] y, output wire [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  function automatic [3:0] gd(input [3:0] x, input [3:0] y = 4'd5); gd = x ^ y; endfunction
  function automatic [3:0] g3(input [3:0] x, input [3:0] z, input [3:0] y = 4'd5); g3 = x ^ y ^ z; endfunction
  wire [3:0] inq = inp;
  assign o = gd(flip(inq));
endmodule
