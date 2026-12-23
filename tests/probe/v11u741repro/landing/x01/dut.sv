class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(8) Zed;
typedef B#(4) Alpha;
typedef B#(8) Mid;
module top (output logic o);
  Zed z;
  Alpha a;
  Mid m;
  assign o = 1'b0;
endmodule
