interface ifc;
  logic [7:0] r;
  if (1) begin : gi
    assign r = 1'b1 ? 8'hA : 8'd0;
  end
endinterface
module dut(output logic [7:0] o);
  ifc u_i();
  assign o = u_i.r;
endmodule
