interface types;
  typedef logic [3:0] nib_t;
endinterface
module child (types t, input logic [7:0] in1, output logic [3:0] y1);
  typedef logic [3:0] nib_t;
  always_comb y1 = nib_t'(in1[3:0]);
endmodule
module top (input logic [7:0] in1, output logic [3:0] y1);
  types t();
  child c (.t(t), .in1(in1), .y1(y1));
endmodule
