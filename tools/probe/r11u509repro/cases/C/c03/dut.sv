module dut(output wire [3:0] o);
  function automatic [3:0] f(input [3:0] x); f = ~x; endfunction
  case (f(4'd3))
    4'd12: begin : k
      case (f(4'd1))
        f(4'd1): assign o = 1;
        default: assign o = 3;
      endcase
    end
    default: assign o = 0;
  endcase
endmodule
