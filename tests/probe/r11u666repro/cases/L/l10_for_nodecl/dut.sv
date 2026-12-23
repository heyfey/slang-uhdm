module dut(input logic a, b, output logic z);
  int i;
  int s;
  initial begin
    s = 0;
    lbl: for (i = 0; i < 3; i++) s = s + i;
  end
endmodule
