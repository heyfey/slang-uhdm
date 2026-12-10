module dut #(parameter int W = 1) (output logic [1:0] o);
  typedef struct packed { logic x; logic y; } s_t;
  localparam s_t D = 2'b10;
  s_t arr [2];
  assign arr[0] = D;
  assign arr[1] = D;
  assign o = arr[0];
endmodule
module top (output logic [1:0] o1, output logic [1:0] o2);
  dut #(.W(2)) u1 (.o(o1));
  dut #(.W(3)) u2 (.o(o2));
endmodule
