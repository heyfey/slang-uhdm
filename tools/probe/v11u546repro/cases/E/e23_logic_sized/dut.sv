module dut(input wire [3:0] a, output wire [3:0] o);
  localparam logic [3:0] P = 4'd6;
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  assign o = flip(flip(P));
endmodule
