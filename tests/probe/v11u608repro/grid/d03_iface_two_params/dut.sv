interface ifc #(parameter int W = 4); logic [W-1:0] d; endinterface
module top (output logic [3:0] o, output logic [7:0] p);
  ifc i1();
  ifc #(.W(8)) i2();
  assign i1.d = 4'h1; assign i2.d = 8'h2;
  assign o = i1.d; assign p = i2.d;
endmodule
