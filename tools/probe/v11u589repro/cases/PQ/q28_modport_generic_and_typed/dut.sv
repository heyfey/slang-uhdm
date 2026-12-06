interface ifc; logic d; modport mp (input d); endinterface
program p (interface i, ifc.mp j, input logic k);
endprogram
module top; ifc x(); ifc y(); logic k; p u (.i(x), .j(y), .k(k)); endmodule
