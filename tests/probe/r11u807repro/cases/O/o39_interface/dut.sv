interface ifc;
  logic [7:0] o;
  assign o = 8'b11111111 + 8'b00000001;
endinterface
module dut(output logic [7:0] q);
  ifc u();
  assign q = u.o;
endmodule
