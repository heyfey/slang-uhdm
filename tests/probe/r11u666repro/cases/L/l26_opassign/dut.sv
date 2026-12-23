module dut(input logic a, b, output logic z);
  int i;
  initial begin
    i = 0;
    lbl: i += 2;
  end
endmodule
