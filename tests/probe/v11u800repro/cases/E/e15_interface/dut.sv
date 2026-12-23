interface ifc;
  initial fork : ii join_none : ii
  initial fork join_any
endinterface
module dut;
  ifc i ();
endmodule
