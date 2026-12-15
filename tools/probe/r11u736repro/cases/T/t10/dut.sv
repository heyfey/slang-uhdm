package p;
  parameter int BW = 1;
  parameter int PW = 3;
  typedef union packed { logic [BW+PW-1:0] a; logic [3:0] b; } u_t;
  parameter u_t PA [2] = '{ 4'd1, 4'd2 };
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
