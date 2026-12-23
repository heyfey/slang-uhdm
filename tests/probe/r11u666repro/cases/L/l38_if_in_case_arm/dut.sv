module dut(input logic [1:0] a, input logic b, output logic z);
  always_comb begin
    case (a)
      2'b00: lbl: if (b) z = 1'b1; else z = 1'b0;
      default: z = ~b;
    endcase
  end
endmodule
