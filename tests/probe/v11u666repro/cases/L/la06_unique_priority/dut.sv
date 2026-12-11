module top(input logic [1:0] s, input logic [3:0] a, output logic [3:0] o);
  always_comb begin
    o = 4'd0;
    u1: unique case (s)
      2'd0: o = a;
      2'd1: o = ~a;
      default: o = 4'd0;
    endcase
    p1: priority if (s[0]) o = 4'd1; else if (s[1]) o = 4'd2;
    z1: casez (s) 2'b1?: o = 4'd9; default: ; endcase
  end
endmodule
