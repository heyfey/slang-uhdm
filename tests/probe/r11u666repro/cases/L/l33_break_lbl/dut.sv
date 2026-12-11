module dut(input logic a, b, output logic z);
  int i;
  initial begin
    for (i = 0; i < 5; i++) begin
      if (i == 3) lbl: break;
    end
  end
endmodule
