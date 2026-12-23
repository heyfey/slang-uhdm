module top(input logic [1:0] s, output logic [7:0] wa);
  always_comb
    case (s)
      2'd0: wa = $bits(8'h1);
      default: wa = $bits('h1);
    endcase
endmodule
