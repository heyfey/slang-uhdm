interface ifc #(parameter [3:0] A = 3);
  logic [127:0] w;
  assign w = {A, 1'b0};
endinterface
module dut (output logic [127:0] w);
  ifc i();
  assign w = i.w;
endmodule
