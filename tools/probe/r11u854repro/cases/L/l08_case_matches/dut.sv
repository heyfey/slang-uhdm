module top(input int x, output logic z);
  always_comb
    case (x) matches
      5: z = 0;
      default: z = 1;
    endcase
endmodule
