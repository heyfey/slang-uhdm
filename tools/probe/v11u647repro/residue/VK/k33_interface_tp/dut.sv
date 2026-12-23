package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage

interface ifk #(parameter type U = logic [5:0]);
  U d;
endinterface
module dut (input logic [5:0] a, output logic [5:0] b);
  ifk #(.U(pq::rec_t)) k ();
  assign k.d = a;
  assign b = k.d;
endmodule
