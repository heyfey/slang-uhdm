interface ifc #(parameter W = 8);
  parameter Z = 1;
  parameter A = W + 1;
  parameter B = A;
  parameter C = Z ? W : 3;
  logic [W + 'd2 : 0] s;
endinterface
class cl #(parameter W = 8);
  localparam Z = 1;
  localparam A = W + 1;
  localparam B = A;
  localparam C = Z ? W : 3;
endclass
module top;
  ifc i();
  ifc #(.W(4)) j();
  cl #(5) h;
endmodule
