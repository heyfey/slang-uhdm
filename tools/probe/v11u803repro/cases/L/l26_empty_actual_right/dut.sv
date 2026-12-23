`define SEL(A, S) A``S.value[1]
module top(output logic y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  assign y = `SEL(rq,);
endmodule
