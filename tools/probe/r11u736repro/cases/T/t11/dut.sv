package p;
  parameter int BW = 1;
  parameter int PW = 3;
  typedef enum logic [BW+PW-1:0] { E0, E1 } e_t;
  parameter e_t PA [2] = '{ E0, E1 };
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
