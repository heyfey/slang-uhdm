module dut(input logic [1:0] a, output logic [1:0] y);
  always_comb
    case (const'(a))
      2'd0: y = 2'd3;
      default: y = a;
    endcase
endmodule
