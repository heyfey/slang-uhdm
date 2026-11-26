interface ifc;
  localparam logic [7:0] D = 8'h12;
  logic [7:0] arr [2];
  always_comb arr = '{default: D};
endinterface
module top (output logic [7:0] o);
  ifc i ();
  assign o = i.arr[0];
endmodule
