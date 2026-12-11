module dut(input logic [1:0] a, input logic b, output logic z);
  always_comb begin
    lbl: casez (a)
      2'b1?: z = b;
      default: z = ~b;
    endcase
  end
endmodule
