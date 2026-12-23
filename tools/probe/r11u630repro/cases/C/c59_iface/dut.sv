interface ifc #(parameter [1:0] A = 1) ();
  logic [2:0] w;
  assign w = {A, 1'b0};
endinterface
module dut (output [2:0] o);
  ifc i();
  assign o = i.w;
endmodule
