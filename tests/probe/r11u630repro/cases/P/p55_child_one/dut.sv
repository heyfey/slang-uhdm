module sub #(parameter [1:0] A = 1) (output [7:0] w);
  assign w = {A, 1'b0};
endmodule
module dut (output [7:0] w);
  sub #(.A(2)) u1(.w(w));
endmodule
