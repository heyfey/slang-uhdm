interface ifc (output logic [1:0] o);
  typedef struct packed { logic x; logic y; } s_t;
  localparam s_t D = 2'b10;
  s_t arr [2];
  assign arr[0] = D;
  assign o = arr[0];
endinterface
module dut (output logic [1:0] o);
  ifc u (.o(o));
endmodule
