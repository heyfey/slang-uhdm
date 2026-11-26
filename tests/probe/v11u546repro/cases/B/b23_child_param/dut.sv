module child #(parameter [3:0] K = 1)(input [3:0] inp, output [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp ^ K; endfunction
  assign o = flip(flip(inp));
endmodule
module dut(input [3:0] inp, output [3:0] o1, output [3:0] o2);
  child #(1) c1(inp, o1);
  child #(2) c2(inp, o2);
endmodule
