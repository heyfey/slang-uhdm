module dut(input logic a, b, output logic z);
  logic q;
  initial begin
    lbl: #1 q = b;
  end
endmodule
