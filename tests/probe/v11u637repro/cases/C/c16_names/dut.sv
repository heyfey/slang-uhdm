module Kid #(parameter type PT = bit) (input logic [3:0] din);
  PT holder;
  assign holder = din;
endmodule
module dut (input logic [3:0] i);
  typedef struct packed { logic [1:0] lo; } Inner;
  typedef struct packed { Inner hi; logic [1:0] tail; } Outer;
  Kid #(.PT(Outer)) inst_k (.din(i));
endmodule
