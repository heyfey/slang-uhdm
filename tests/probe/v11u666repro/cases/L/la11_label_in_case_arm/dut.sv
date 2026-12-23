module top(input logic [1:0] s, input logic [3:0] a, output logic [3:0] o);
  always_comb begin
    o = 4'd0;
    c1: case (s)
      2'd0: l1: if (a[0]) o = a;
      2'd1: l2: o = ~a;
      default: l3: o = 4'd0;
    endcase
  end
endmodule
