module dut(input logic [1:0] a, input logic b, output logic z);
  always_comb begin
    lbl: case (a) inside
      2'b00: z = b;
      default: z = ~b;
    endcase
  end
endmodule
