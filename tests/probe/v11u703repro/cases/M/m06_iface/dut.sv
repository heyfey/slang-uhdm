interface mi #(parameter type DT = logic);
  typedef struct packed { DT [1:0] fld; logic tag; } rec_t;
  rec_t rv;
endinterface
module dut (input logic i, output logic o);
  mi ii ();
  assign ii.rv = '0;
  assign o = ii.rv.tag ^ i;
endmodule
