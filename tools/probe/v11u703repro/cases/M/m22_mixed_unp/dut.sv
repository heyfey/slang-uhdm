package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module mm #(parameter type DT = logic) (input logic i, output logic o);
  typedef struct { DT [1:0] fld [2]; logic tag; } rec_t;
  rec_t rv;
  assign rv.tag = i;
  assign o = rv.tag;
endmodule
module dut (input logic i, output logic o);
  mm u (.i, .o);
endmodule
