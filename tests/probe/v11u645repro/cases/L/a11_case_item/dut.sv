module top(input logic [3:0] b, output logic [3:0] o);
  let A = 1;
  always_comb
    case (b)
      A: o = 4'd1;
      default: o = 4'd0;
    endcase
endmodule
