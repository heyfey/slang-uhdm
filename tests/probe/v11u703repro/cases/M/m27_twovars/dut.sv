package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module mm #(parameter type DT = logic) (input logic i, output logic o);
  typedef struct packed { DT [1:0] fld; logic tag; } rec_t;
  rec_t rv, rw;
  assign rv = '0;
  assign rw = '0;
  assign o = rv.tag ^ rw.tag ^ i;
endmodule
module dut (input logic i, output logic o);
  mm u (.i, .o);
endmodule
