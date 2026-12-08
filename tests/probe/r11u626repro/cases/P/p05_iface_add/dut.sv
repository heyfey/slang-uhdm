interface ifc;
  if (1) begin : g
    logic [31:0] lv;
    assign lv = 1'b1 ? (32'd2 + 32'd3) : 32'd0;
  end
endinterface
module dut(output logic [31:0] o);
  ifc i();
  assign o = i.g.lv;
endmodule
