interface ifc #(parameter logic [3:0][1:0] A = {8'hA5}, parameter logic [3:0][1:0] B = A);
  logic x;
endinterface
module top (output logic o);
  ifc i();
  assign o = i.x;
endmodule
