module dut(input logic a, b, output logic z);
  int i;
  initial begin
    i = 0;
    lbl: repeat (3) i = i + 1;
  end
endmodule
