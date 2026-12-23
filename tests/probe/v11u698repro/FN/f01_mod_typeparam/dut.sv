module leaf #(type T = logic [3:0]) (input T i, output T o); assign o = i; endmodule
module top; logic [7:0] a, b; leaf #(.T(logic [7:0])) u (.i(a), .o(b)); endmodule
