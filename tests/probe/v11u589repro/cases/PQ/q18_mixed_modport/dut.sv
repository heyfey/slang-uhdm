interface ifc; logic [3:0] d; modport mp (input d); endinterface
program p (ifc.mp i, input logic [3:0] a, output int o);
endprogram
module top; ifc x(); logic [3:0] a; int o; p u (.i(x), .a(a), .o(o)); endmodule
