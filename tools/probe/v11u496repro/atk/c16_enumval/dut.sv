package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b10};
  typedef enum logic [3:0] {EA = X, EB = 4'h0} e_t;
endpackage
module dut (output logic [3:0] o);
  assign o = p1::EA;
endmodule
