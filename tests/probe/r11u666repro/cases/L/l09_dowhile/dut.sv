module dut(input logic a, b, output logic z);
  int i;
  initial begin
    i = 0;
    lbl: do i = i + 1; while (i < 3);
  end
endmodule
