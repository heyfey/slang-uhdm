module gc #(parameter [3:0] A = 3) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
module child #(parameter [3:0] B = 3) (output logic [127:0] w);
  gc #(.A(B+1)) g(.w(w));
endmodule
module dut (output logic [127:0] w);
  child #(.B(5)) u(.w(w));
endmodule
