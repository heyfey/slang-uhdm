module dut(input logic a, b, output logic z);
  int i;
  initial begin
    i = 0;
    lbl: while (i < 3) i = i + 1;
  end
endmodule
