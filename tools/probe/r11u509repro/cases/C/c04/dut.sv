module dut #(parameter int P = 3) (output wire [3:0] o);
  function automatic [3:0] f(input [3:0] x); f = ~x; endfunction
  case (P)
    f(4'd12): assign o = 1;
    default: assign o = 0;
  endcase
endmodule
