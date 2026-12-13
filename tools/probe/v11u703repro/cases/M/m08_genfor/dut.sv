package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module mm #(parameter type DT = logic) (input logic i, output logic o);
  for (genvar g = 0; g < 3; g++) begin : gf
    typedef struct packed { DT [1:0] fld; logic tag; } rec_t;
    rec_t rv;
    assign rv = '0;
  end
  assign o = gf[2].rv.tag ^ i;
endmodule
module dut (input logic i, output logic o);
  mm u (.i, .o);
endmodule
