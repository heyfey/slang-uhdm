module dut(output wire [3:0] o, output wire [3:0] p);
  function automatic [3:0] f(input [3:0] x); f = ~x; endfunction
  assign p = 0;
  case (f(4'd3))
    f(4'd3): assign o = 1;
    default: assign o = 0;
  endcase
endmodule
