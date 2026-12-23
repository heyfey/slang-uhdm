interface ifc();
  typedef logic [8-1:0] td_t;
  td_t [1:0] vv;
  assign vv = '0;
endinterface
module top(output logic o);
  ifc u();
  assign o = u.vv[0][0];
endmodule
