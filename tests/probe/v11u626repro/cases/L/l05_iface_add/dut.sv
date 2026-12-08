interface ifc;
  if (1) begin : gi
    logic [7:0] q;
    assign q = 1'b1 ? (8'd2 + 8'd3) : 8'd6;
  end
endinterface
module dut(output logic [7:0] o);
  ifc u_i();
endmodule
