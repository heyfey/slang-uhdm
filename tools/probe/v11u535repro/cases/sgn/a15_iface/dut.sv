interface bus #(parameter signed K = -2);
  logic signed [15:0] v;
  assign v = K;
endinterface
module dut(output logic signed [15:0] y0, y1);
  bus b0();
  bus #(.K(-6)) b1();
  assign y0 = b0.v;
  assign y1 = b1.v;
endmodule
