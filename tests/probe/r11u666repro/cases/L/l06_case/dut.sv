module dut(input logic a, b, output logic z);
  always_comb begin
    lbl: case (a)
      1'b0: z = b;
      default: z = ~b;
    endcase
  end
endmodule
