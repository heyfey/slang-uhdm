module dut(input logic a, b, output logic z);
  logic q;
  initial begin
    lbl: wait (a) q = b;
  end
endmodule
