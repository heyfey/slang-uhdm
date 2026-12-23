module dut(input logic a, b, output logic z);
  int i;
  initial begin
    i = 0;
    lbl: while (i < 5) begin
      i = i + 1;
      if (i == 3) disable lbl;
    end
  end
endmodule
