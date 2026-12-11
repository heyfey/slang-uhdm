interface ifc;
  logic [3:0] len;
endinterface
module top(output logic o);
  ifc i();
  assign o = i.len[0];
endmodule
