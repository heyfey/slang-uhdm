package q;
  parameter int A = 5;
endpackage
module wrap import q::*; (output logic [7:0] w);
  assign w = A[3:0] + 1;
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
