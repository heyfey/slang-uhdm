module top(input logic [3:0] s, output logic o);
  localparam A = 6, B = 5;
  always_comb
    case (s)
      (A ^ B): o = 1'b1;
      default: o = 1'b0;
    endcase
endmodule
