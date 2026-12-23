interface types;
  typedef logic [3:0] arr_t [2];
endinterface
module child (types t, input logic [3:0] in1, output logic [3:0] y1);
  typedef t.arr_t arr_t;
  arr_t m;
  assign m[0] = in1;
  assign y1 = m[0];
endmodule
module top (input logic [3:0] in1, output logic [3:0] y1);
  types t();
  child c (.t(t), .in1(in1), .y1(y1));
endmodule
