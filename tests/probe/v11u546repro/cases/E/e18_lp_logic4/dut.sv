module dut(input wire [3:0] a, output wire [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  localparam logic [3:0] P = 6;
  assign o = flip(flip(P));
endmodule
