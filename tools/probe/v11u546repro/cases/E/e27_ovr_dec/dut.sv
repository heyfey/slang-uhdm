module child #(parameter [3:0] P = 4'd6)(output wire [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  assign o = flip(flip(P));
endmodule
module dut(output wire [3:0] o);
  child #(.P(6)) c(o);
endmodule
