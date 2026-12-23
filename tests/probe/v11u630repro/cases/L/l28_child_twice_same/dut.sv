module child #(parameter [3:0] A = 3) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
module dut (output logic [127:0] w, output logic [127:0] v);
  child #(.A(5)) u(.w(w));
  child #(.A(5)) u2(.w(v));
endmodule
