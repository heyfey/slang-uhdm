// § patternCaseItems511
module top(output logic [7:0] y);
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u_t;
  u_t t;
  always_comb
    case (t) matches
      default: y = 8'hff;
      tagged b .w: y = w;
    endcase
endmodule
