package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module mm #(parameter type DT = logic) (input logic i, output logic o);
  typedef union packed { DT [1:0] fld; logic [1:0] raw; } rec_t;
  rec_t rv;
  assign rv = '0;
  assign o = rv.raw[0] ^ i;
endmodule
module dut (input logic i, output logic o);
  mm u (.i, .o);
endmodule
