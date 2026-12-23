module child #(parameter int A = 1) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
module dut(output logic [127:0] w);
  child #(.A(-5)) u(.w(w));
endmodule
