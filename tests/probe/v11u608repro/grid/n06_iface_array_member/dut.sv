interface ifc; logic [3:0] d; logic v; endinterface
module top (output logic [3:0] o);
  ifc i[2]();
  assign i[0].d = 4'h1; assign i[1].d = 4'h2;
  assign i[0].v = 1'b1; assign i[1].v = 1'b0;
  assign o = i[0].v ? i[0].d : i[1].d;
endmodule
