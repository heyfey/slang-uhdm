package p1;
  typedef logic [3:0] t_t;
  parameter logic [1:0] C0 = 2'b01;
  parameter t_t X = {C0, 2'b10};
endpackage
module dut #(parameter p1::t_t P = p1::X) (output logic [3:0] q);
  assign q = P;
endmodule
