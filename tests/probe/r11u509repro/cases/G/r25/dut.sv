// r11u509 G/r25: case-generate function-call spans
// The grid and its README: tools/probe/r11u509repro/README.md.
module dut(output wire [3:0] o, output wire [3:0] p);
  function automatic [3:0] f(input [3:0] x); f = ~x; endfunction
  generate
    case (f(4'd3))
      f(4'd3): assign o = 1;
      default: assign o = 0;
    endcase
    assign p = 0;
  endgenerate
endmodule
