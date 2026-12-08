module child #(parameter A = 4'd1 + 4'd1) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
module dut(output logic [127:0] w);
  child #(.A(4'd5)) u(.w(w));
endmodule
