module top(input logic [3:0] a, output logic [3:0] o);
  always_comb begin : blk
    logic t;
    t = a[0];
    o = 4'd0;
    l1: if (t) o = a;
    l2: case (t) 1'b1: o = ~a; default: ; endcase
  end
endmodule
