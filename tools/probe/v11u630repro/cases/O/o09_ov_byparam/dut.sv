module child #(parameter A = 1) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
module dut #(parameter int P = 6) (output logic [127:0] w);
  child #(.A(P)) u(.w(w));
endmodule
