package q;
  parameter int A = 5;
endpackage
module wrap (output logic [7:0] w);
  assign w = q::A[3:0] + 1;
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
