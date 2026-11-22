module dut(output wire [3:0] o);
  function automatic [3:0] f(input [3:0] x); f = ~x; endfunction
  if (f(4'd3) == 4'd12) begin : g
    assign o = 1;
  end
endmodule
