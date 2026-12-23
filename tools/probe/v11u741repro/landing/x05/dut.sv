class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(2) Uy;
module top (output logic o);
  typedef B#(5) My;
  typedef B#(6) Mx;
  My a;
  Mx b;
  Uy c;
  assign o = 1'b0;
endmodule
typedef B#(3) Ux;
