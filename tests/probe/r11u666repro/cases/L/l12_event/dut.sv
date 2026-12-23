module dut(input logic a, b, output logic z);
  logic q;
  initial begin
    lbl: @(a) q = b;
  end
endmodule
