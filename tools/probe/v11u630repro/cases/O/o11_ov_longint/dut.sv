module child #(parameter A = 1) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
module dut #(parameter longint L = 7) (output logic [127:0] w);
  child #(.A(L)) u(.w(w));
endmodule
