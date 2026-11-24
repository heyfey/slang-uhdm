localparam int K = 5;
interface ifc(input logic [7:0] a); endinterface
module top; ifc u(.a(K)); endmodule
