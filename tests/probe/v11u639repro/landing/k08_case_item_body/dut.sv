typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (input logic [1:0] s, output l2_t o);
  always_comb begin
    case (s)
      2'd0: o = l2_t'{a: 4'd1, b: 4'd2};
      default: o = l2_t'{a: 4'd0, b: 4'd0};
    endcase
  end
endmodule
