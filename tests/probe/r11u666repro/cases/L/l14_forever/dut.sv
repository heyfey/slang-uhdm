module dut(input logic a, b, output logic z);
  logic q;
  initial begin
    lbl: forever #1 q = b;
  end
endmodule
