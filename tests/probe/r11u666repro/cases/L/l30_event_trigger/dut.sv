module dut(input logic a, b, output logic z);
  event ev;
  initial begin
    lbl: -> ev;
  end
endmodule
