interface ifc;
  logic [31:0] arr [4];
endinterface
module top(output logic [3:0] o);
  ifc i0();
  assign o = i0.arr[3][3:0];
endmodule
