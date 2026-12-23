// § patternCaseItems511
module top(input logic [7:0] d, output logic [7:0] y);
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; void n; } u_t;
  u_t t;
  always_comb begin
    case (t) matches
      tagged a .v:                 y = {4'b0, v};
      tagged b .w &&& (w > 8'd3):  y = w;
      default:                     y = 8'hff;
    endcase
  end
endmodule
