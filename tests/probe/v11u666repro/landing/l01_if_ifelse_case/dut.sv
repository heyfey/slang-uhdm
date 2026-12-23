module top(input logic [3:0] a, output logic [3:0] o);
  always_comb begin
    o = 4'd0;
    l1: if (a[0]) o = 4'd1;
    l2: if (a[1]) o = 4'd2; else o = 4'd3;
    l3: case (a[3:2])
      2'd0: o = 4'd4;
      default: o = o;
    endcase
  end
endmodule
