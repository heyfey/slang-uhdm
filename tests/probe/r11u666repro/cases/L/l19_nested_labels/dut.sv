module dut(input logic a, b, output logic z);
  always_comb begin
    lbl: if (a) in1: z = b; else z = ~b;
  end
endmodule
