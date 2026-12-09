interface types;
  typedef logic [3:0] nib_t;
endinterface
module child (types t, input logic [7:0] in1, output logic [3:0] y1);
  typedef t.nib_t n1_t;
  typedef n1_t n2_t;
  n2_t n;
  assign n = in1[3:0];
  assign y1 = n;
endmodule
module top (input logic [7:0] in1, output logic [3:0] y1);
  types t();
  child c (.t(t), .in1(in1), .y1(y1));
endmodule
